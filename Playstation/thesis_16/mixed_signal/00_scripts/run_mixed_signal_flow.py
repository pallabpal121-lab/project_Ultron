#!/usr/bin/env python3
"""Closed-loop mixed-signal automation flow for the 16-sensor ASIC.

Uses Synopsys VCS for RTL control capture & PWM simulation, live Synopsys HSPICE
for SCL 180nm 3.3V transistor-level AFE co-simulation (or optional LTspice .raw /
cached CSV fallback), and produces reports and PWL control files.
Compatible with Python 3.6+.
"""
import argparse
import bisect
import csv
import os
import shutil
import struct
import subprocess
import sys
from pathlib import Path
from typing import Dict, List, Optional, Tuple


MIXED_SIGNAL_DIR = Path(__file__).resolve().parents[1]
PROJECT_ROOT = MIXED_SIGNAL_DIR.parent
DIGITAL_RTL = PROJECT_ROOT / "digital" / "00_rtl" / "asic.v"
ANALOG_LTSPICE = PROJECT_ROOT / "analog" / "00_schematics_ltspice" / "schematics"

TB_CONTROL = MIXED_SIGNAL_DIR / "00_testbenches" / "tb_control_capture.v"
TB_PWM = MIXED_SIGNAL_DIR / "00_testbenches" / "tb_pwm_from_adc.v"

CONTROL_DIR = MIXED_SIGNAL_DIR / "01_control_capture"
CONTROL_WORK_DIR = CONTROL_DIR / "work"
CONTROL_LOG_DIR = CONTROL_DIR / "logs"

ADC_DIR = MIXED_SIGNAL_DIR / "02_adc_interface"

PWM_DIR = MIXED_SIGNAL_DIR / "03_pwm_closed_loop"
PWM_WORK_DIR = PWM_DIR / "work"
PWM_LOG_DIR = PWM_DIR / "logs"

ANALYSIS_DIR = MIXED_SIGNAL_DIR / "04_analysis"

PRESSURE_ASC = ANALOG_LTSPICE / "asic_pressure.asc"
TEMPERATURE_ASC = ANALOG_LTSPICE / "asic_temperature.asc"
PRESSURE_RAW = PRESSURE_ASC.with_suffix(".raw")
TEMPERATURE_RAW = TEMPERATURE_ASC.with_suffix(".raw")

SIM_END_S = 200e-6
ADC_SAMPLE_PERIOD_S = 1e-6
ADC_SAMPLE_COUNT = int(SIM_END_S / ADC_SAMPLE_PERIOD_S)
PWL_STEP_EPS_S = 1e-12
LOGIC_HIGH_V = 3.3
ADC_VREF_V = 3.3
SENSOR_PRESSURE_DIR = PROJECT_ROOT / "analog" / "00_sensor_data" / "pressure"
SENSOR_TEMP_DIR = PROJECT_ROOT / "analog" / "00_sensor_data" / "temperature"
SCL180_PDK = os.environ.get("SCL180_PDK") or "/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180"
SCL_HV_LIB = os.path.join(
    SCL180_PDK, "pdk", "cdns", "sclpdk_v3", "HOTCODE", "models", "ts18scl", "v2.0", "hspice", "ts18sl_scl.lib"
)
ADC_WORK_DIR = ADC_DIR / "work"
ADC_LOG_DIR = ADC_DIR / "logs"

DEBUG_SIGNALS = [
    "V(p_u1_in)",
    "V(p_u1_out)",
    "V(p_u2_out)",
    "V(t_u1_in)",
    "V(t_u1_out)",
    "V(t_u2_out)",
    "V(mode)",
    "V(mode_bar)",
]


def ensure_dirs():
    for path in (
        CONTROL_DIR,
        CONTROL_WORK_DIR,
        CONTROL_LOG_DIR,
        ADC_DIR,
        ADC_WORK_DIR,
        ADC_LOG_DIR,
        PWM_DIR,
        PWM_WORK_DIR,
        PWM_LOG_DIR,
        ANALYSIS_DIR,
    ):
        path.mkdir(parents=True, exist_ok=True)


def run_command(cmd, cwd, log_dir, log_name):
    # type: (List[str], Path, Path, str) -> None
    log_dir.mkdir(parents=True, exist_ok=True)
    log_path = log_dir / log_name
    with log_path.open("w", encoding="utf-8") as log:
        log.write("COMMAND: " + " ".join(cmd) + "\n\n")
        result = subprocess.run(
            cmd,
            cwd=str(cwd),
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            universal_newlines=True,
        )
        log.write(result.stdout)
    if result.returncode != 0:
        raise RuntimeError("Command failed ({}). See {}".format(" ".join(cmd), log_path))


def check_vcs():
    # type: () -> str
    vcs_bin = shutil.which("vcs")
    if not vcs_bin:
        raise RuntimeError(
            "Synopsys 'vcs' not found in PATH. Run 'source ../../../source_eda.sh' first."
        )
    return vcs_bin


def check_hspice():
    # type: () -> Optional[str]
    return shutil.which("hspice")


def _load_pwl_pairs(path, scale=1.0):
    # type: (Path, float) -> List[Tuple[float, float]]
    pairs = []
    with path.open("r", encoding="utf-8") as f:
        for line in f:
            toks = line.strip().split()
            if len(toks) >= 2:
                pairs.append((float(toks[0]), float(toks[1]) * scale))
    if not pairs:
        raise RuntimeError("Empty PWL file: {}".format(path))
    return pairs


def _format_spice_pwl(node, src_name, pairs):
    # type: (str, str, List[Tuple[float, float]]) -> str
    lines = ["{} {} 0 PWL(".format(src_name, node)]
    for t, v in pairs:
        lines.append("+ {:.9e} {:.6f}".format(t, v))
    lines.append("+ )")
    return "\n".join(lines)


def _parse_hspice_print_tran(lis_path):
    # type: (Path) -> Tuple[List[float], List[Tuple[float, float, float, float]]]
    times = []
    values = []
    with lis_path.open("r", errors="ignore") as f:
        text = f.read()
    if "**error**" in text.lower() or "job aborted" in text.lower():
        raise RuntimeError("HSPICE AFE co-sim error in {}".format(lis_path))
    in_table = False
    for line in text.splitlines():
        s = line.strip()
        if "vout_p_u2" in s and "vout_p_u1" in s and "vout_t_u2" in s:
            in_table = True
            continue
        if in_table:
            if not s or s.startswith("*") or "job concluded" in s.lower():
                continue
            if s.startswith("y") and values:
                in_table = False
                continue
            toks = s.split()
            if len(toks) >= 5:
                try:
                    t = float(toks[0].replace("u", "e-6").replace("n", "e-9").replace("m", "e-3").replace("p", "e-12"))
                    p2 = float(toks[1].replace("u", "e-6").replace("n", "e-9").replace("m", "e-3").replace("p", "e-12"))
                    p1 = float(toks[2].replace("u", "e-6").replace("n", "e-9").replace("m", "e-3").replace("p", "e-12"))
                    t2 = float(toks[3].replace("u", "e-6").replace("n", "e-9").replace("m", "e-3").replace("p", "e-12"))
                    t1 = float(toks[4].replace("u", "e-6").replace("n", "e-9").replace("m", "e-3").replace("p", "e-12"))
                    times.append(t)
                    values.append((p2, p1, t2, t1))
                except ValueError:
                    pass
    if len(times) < 10:
        raise RuntimeError("Failed to parse HSPICE .print tran table from {}".format(lis_path))
    return times, values


def run_hspice_afe_cosim(hspice_bin):
    # type: (str) -> Tuple[List[float], List[Tuple[float, float, float, float]]]
    print("[STEP 02] Running live Synopsys HSPICE SCL180 AFE co-simulation driven by VCS control PWL...")
    if ADC_WORK_DIR.exists():
        shutil.rmtree(str(ADC_WORK_DIR))
    ADC_WORK_DIR.mkdir(parents=True, exist_ok=True)

    sp_lines = [
        "* Thesis 16 Mixed-Signal SCL 180nm 3.3V AFE Co-Simulation (VCS Control -> HSPICE)",
        ".lib '{}' tt_hv".format(SCL_HV_LIB),
        ".lib '{}' res2t_typ".format(SCL_HV_LIB),
        ".option numdgt=7 ingold=2",
        "Vdda vdda 0 DC=3.3",
        "Vssa vssa 0 DC=0.0",
        "",
        ".subckt scl180_opamp inm inp vout vdd vss",
        "Ibias nbias vss DC=20u",
        "Mbias nbias nbias vdd vdd phv w=20u l=0.5u",
        "Mtail ntail nbias vdd vdd phv w=40u l=0.5u",
        "M1 nout1 inm ntail vdd phv w=30u l=0.5u",
        "M2 nout2 inp ntail vdd phv w=30u l=0.5u",
        "M3 nout1 nout1 vss vss nhv w=10u l=0.5u",
        "M4 nout2 nout1 vss vss nhv w=10u l=0.5u",
        "M5 vout nout2 vss vss nhv w=30u l=0.5u",
        "M6 vout nbias vdd vdd phv w=60u l=0.5u",
        "Cc nout2 ncc 1.2p",
        "Rz ncc vout 1.5k",
        "Cload vout vss 2.0p",
        ".ends scl180_opamp",
        "",
        _format_spice_pwl("mode", "V_mode", _load_pwl_pairs(CONTROL_DIR / "mode_ctrl.txt")),
        _format_spice_pwl("mode_bar", "V_mode_bar", _load_pwl_pairs(CONTROL_DIR / "mode_ctrl_inv.txt")),
    ]

    for ch in range(8):
        # 0.5x divider-scaled sensor inputs + 2.0x AFE keeps nhv MUX well above Vth and output within 3.3V swing
        sp_lines.append(_format_spice_pwl("sp{}".format(ch), "Vsp{}".format(ch), _load_pwl_pairs(SENSOR_PRESSURE_DIR / "p{}.txt".format(ch + 1), scale=0.5)))
        sp_lines.append(_format_spice_pwl("psel{}".format(ch), "Vpsel{}".format(ch), _load_pwl_pairs(CONTROL_DIR / "pressure_sel{}.txt".format(ch))))
        sp_lines.append(_format_spice_pwl("st{}".format(ch), "Vst{}".format(ch), _load_pwl_pairs(SENSOR_TEMP_DIR / "t{}.txt".format(ch + 1), scale=1.0)))
        sp_lines.append(_format_spice_pwl("tsel{}".format(ch), "Vtsel{}".format(ch), _load_pwl_pairs(CONTROL_DIR / "temperature_sel{}.txt".format(ch))))

    sp_lines.extend([
        "",
        "* Pressure 8-to-2 MUX (Lane 0: sp0..3 -> n_p_u2_in; Lane 1: sp4..7 -> n_p_l1)",
        "Mp0 n_p_u2_in psel0 sp0 0 nhv w=10u l=0.35u",
        "Mp1 n_p_u2_in psel1 sp1 0 nhv w=10u l=0.35u",
        "Mp2 n_p_u2_in psel2 sp2 0 nhv w=10u l=0.35u",
        "Mp3 n_p_u2_in psel3 sp3 0 nhv w=10u l=0.35u",
        "Mp4 n_p_l1    psel4 sp4 0 nhv w=10u l=0.35u",
        "Mp5 n_p_l1    psel5 sp5 0 nhv w=10u l=0.35u",
        "Mp6 n_p_l1    psel6 sp6 0 nhv w=10u l=0.35u",
        "Mp7 n_p_l1    psel7 sp7 0 nhv w=10u l=0.35u",
        "Mp_pass_u1  n_p_u1_in mode_bar n_p_l1 0 nhv w=10u l=0.35u",
        "Mp_shunt_u1 n_p_u1_in mode     vssa   0 nhv w=10u l=0.35u",
        "Mp_mode_rt  n_p_u2_in mode     n_p_l1 0 nhv w=10u l=0.35u",
        "Rp_u2_bleed n_p_u2_in 0 50Meg",
        "Rp_l1_bleed n_p_l1    0 50Meg",
        "Cp_u2_hold  n_p_u2_in 0 1p",
        "Cp_u1_hold  n_p_u1_in 0 1p",
        "X_op_p2 np2n n_p_u2_in vout_p_u2 vdda vssa scl180_opamp",
        "R_in_p2 np2n vssa      500k",
        "R_fb_p2 np2n vout_p_u2 500k",
        "R_pd_p2 vout_p_u2 vssa 1Meg",
        "X_op_p1 np1n n_p_u1_in vout_p_u1 vdda vssa scl180_opamp",
        "R_in_p1 np1n vssa      500k",
        "R_fb_p1 np1n vout_p_u1 500k",
        "R_pd_p1 vout_p_u1 vssa 1Meg",
        "",
        "* Temperature 8-to-2 MUX (Lane 2: st0..3 -> n_t_u2_in; Lane 3: st4..7 -> n_t_l1)",
        "Mt0 n_t_u2_in tsel0 st0 0 nhv w=10u l=0.35u",
        "Mt1 n_t_u2_in tsel1 st1 0 nhv w=10u l=0.35u",
        "Mt2 n_t_u2_in tsel2 st2 0 nhv w=10u l=0.35u",
        "Mt3 n_t_u2_in tsel3 st3 0 nhv w=10u l=0.35u",
        "Mt4 n_t_l1    tsel4 st4 0 nhv w=10u l=0.35u",
        "Mt5 n_t_l1    tsel5 st5 0 nhv w=10u l=0.35u",
        "Mt6 n_t_l1    tsel6 st6 0 nhv w=10u l=0.35u",
        "Mt7 n_t_l1    tsel7 st7 0 nhv w=10u l=0.35u",
        "Mt_pass_u1  n_t_u1_in mode_bar n_t_l1 0 nhv w=10u l=0.35u",
        "Mt_shunt_u1 n_t_u1_in mode     vssa   0 nhv w=10u l=0.35u",
        "Mt_mode_rt  n_t_u2_in mode     n_t_l1 0 nhv w=10u l=0.35u",
        "Rt_u2_bleed n_t_u2_in 0 50Meg",
        "Rt_l1_bleed n_t_l1    0 50Meg",
        "Ct_u2_hold  n_t_u2_in 0 1p",
        "Ct_u1_hold  n_t_u1_in 0 1p",
        "X_op_t2 nt2n n_t_u2_in vout_t_u2 vdda vssa scl180_opamp",
        "R_in_t2 nt2n vssa      100k",
        "R_fb_t2 nt2n vout_t_u2 650k",
        "R_pd_t2 vout_t_u2 vssa 1Meg",
        "X_op_t1 nt1n n_t_u1_in vout_t_u1 vdda vssa scl180_opamp",
        "R_in_t1 nt1n vssa      100k",
        "R_fb_t1 nt1n vout_t_u1 650k",
        "R_pd_t1 vout_t_u1 vssa 1Meg",
        "",
        ".tran 0.5u 200u",
        ".print tran v(vout_p_u2) v(vout_p_u1) v(vout_t_u2) v(vout_t_u1)",
        ".end",
    ])

    sp_path = ADC_WORK_DIR / "ms_afe_cosim.sp"
    sp_path.write_text("\n".join(sp_lines) + "\n", encoding="utf-8")
    run_command([hspice_bin, "-i", str(sp_path), "-o", "ms_afe_cosim"], ADC_WORK_DIR, ADC_LOG_DIR, "05_hspice_afe_cosim.log")
    return _parse_hspice_print_tran(ADC_WORK_DIR / "ms_afe_cosim.lis")


def run_vcs_control_capture():
    # type: () -> Path
    print("[STEP 01a] Running Synopsys VCS control capture (sensor_sel[15:0] & mode)...")
    vcs_bin = check_vcs()
    if not DIGITAL_RTL.is_file():
        raise FileNotFoundError("Missing RTL: {}".format(DIGITAL_RTL))

    trace_path = CONTROL_DIR / "control_trace.csv"
    if trace_path.exists():
        trace_path.unlink()

    if CONTROL_WORK_DIR.exists():
        shutil.rmtree(str(CONTROL_WORK_DIR))
    CONTROL_WORK_DIR.mkdir(parents=True, exist_ok=True)

    simv_bin = CONTROL_WORK_DIR / "simv_ctrl"
    run_command(
        [
            vcs_bin,
            "-full64",
            "-sverilog",
            "+v2k",
            "-timescale=1ns/1ps",
            str(DIGITAL_RTL),
            str(TB_CONTROL),
            "-top",
            "tb_control_capture",
            "-o",
            str(simv_bin),
        ],
        CONTROL_WORK_DIR,
        CONTROL_LOG_DIR,
        "01_vcs_ctrl_compile.log",
    )
    run_command(
        [str(simv_bin), "+TRACE_FILE={}".format(trace_path)],
        CONTROL_WORK_DIR,
        CONTROL_LOG_DIR,
        "02_vcs_ctrl_sim.log",
    )
    if not trace_path.is_file():
        raise FileNotFoundError("VCS control simulation did not create {}".format(trace_path))
    return trace_path


def load_control_trace(trace_path):
    # type: (Path) -> List[Tuple[float, int, int]]
    rows = []
    with trace_path.open("r", encoding="utf-8") as f:
        reader = csv.DictReader(f)
        for row in reader:
            rows.append((float(row["time_s"]), int(row["mode"]), int(row["sensor_sel_hex"], 16)))
    if not rows:
        raise RuntimeError("Control trace is empty: {}".format(trace_path))
    if rows[0][0] > 0.0:
        rows.insert(0, (0.0, rows[0][1], rows[0][2]))
    if rows[-1][0] < SIM_END_S:
        rows.append((SIM_END_S, rows[-1][1], rows[-1][2]))
    return rows


def write_bit_pwl(path, transitions):
    # type: (Path, List[Tuple[float, int]]) -> None
    with path.open("w", encoding="utf-8", newline="\n") as f:
        prev_value = transitions[0][1]
        f.write("0.000000000000e+00 {:.1f}\n".format(prev_value * LOGIC_HIGH_V))
        last_written_time = 0.0
        for time_s, value in transitions[1:]:
            time_s = max(0.0, min(SIM_END_S, time_s))
            before_s = max(0.0, time_s - PWL_STEP_EPS_S)
            if before_s > last_written_time:
                f.write("{:.12e} {:.1f}\n".format(before_s, prev_value * LOGIC_HIGH_V))
                last_written_time = before_s
            if time_s > last_written_time:
                f.write("{:.12e} {:.1f}\n".format(time_s, value * LOGIC_HIGH_V))
                last_written_time = time_s
            prev_value = value
        if SIM_END_S > last_written_time:
            f.write("{:.12e} {:.1f}\n".format(SIM_END_S, prev_value * LOGIC_HIGH_V))


def convert_control_trace_to_pwl(trace_path):
    # type: (Path) -> None
    print("[STEP 01b] Exporting 3.3V SPICE/HSPICE PWL control waveforms to 01_control_capture/...")
    rows = load_control_trace(trace_path)

    mode_transitions = []
    last_mode = None
    for time_s, mode, _ in rows:
        if mode != last_mode:
            mode_transitions.append((time_s, mode))
            last_mode = mode
    write_bit_pwl(CONTROL_DIR / "mode_ctrl.txt", mode_transitions)
    write_bit_pwl(CONTROL_DIR / "mode_ctrl_inv.txt", [(t, 1 - m) for t, m in mode_transitions])

    for channel in range(8):
        p_trans = []
        t_trans = []
        last_p = None
        last_t = None
        for time_s, _, sensor_sel in rows:
            p_val = (sensor_sel >> channel) & 1
            t_val = (sensor_sel >> (channel + 8)) & 1
            if p_val != last_p:
                p_trans.append((time_s, p_val))
                last_p = p_val
            if t_val != last_t:
                t_trans.append((time_s, t_val))
                last_t = t_val
        write_bit_pwl(CONTROL_DIR / "pressure_sel{}.txt".format(channel), p_trans)
        write_bit_pwl(CONTROL_DIR / "temperature_sel{}.txt".format(channel), t_trans)


def read_ltspice_raw(path):
    # type: (Path) -> Tuple[List[str], List[float], List[Tuple[float, ...]]]
    data = path.read_bytes()
    marker = None
    marker_start = -1
    for candidate in ("Binary:\n".encode("utf-16le"), "Binary:\r\n".encode("utf-16le")):
        marker_start = data.find(candidate)
        if marker_start >= 0:
            marker = candidate
            break
    if marker is None:
        raise RuntimeError("Could not find LTspice binary marker in {}".format(path))

    header = data[: marker_start + len(marker)].decode("utf-16le", errors="ignore")
    body = data[marker_start + len(marker) :]

    names = []
    point_count = 0
    for line in header.splitlines():
        if line.startswith("No. Points:"):
            point_count = int(line.split(":", 1)[1].strip())
        parts = line.strip().split()
        if len(parts) >= 3 and parts[0].isdigit():
            names.append(parts[1].lower())

    times = []
    values = []
    offset = 0
    value_count = len(names) - 1
    value_format = "<" + "f" * value_count
    value_size = 4 * value_count

    for _ in range(point_count):
        times.append(struct.unpack_from("<d", body, offset)[0])
        offset += 8
        values.append(struct.unpack_from(value_format, body, offset))
        offset += value_size

    return names, times, values


def value_at(names, times, values, signal, target_s):
    signal = signal.lower()
    if signal not in names:
        raise KeyError("{} not found in raw file".format(signal))
    value_index = names.index(signal) - 1
    pos = bisect.bisect_left(times, target_s)
    if pos <= 0:
        return values[0][value_index]
    if pos >= len(times):
        return values[-1][value_index]
    before = pos - 1
    if abs(times[pos] - target_s) < abs(target_s - times[before]):
        return values[pos][value_index]
    return values[before][value_index]


def clamp_code(raw_value):
    return max(0, min(4095, int(round(raw_value))))


def prepare_adc_samples(from_raw=False, extra_signals=None, use_cached_adc=False):
    # type: (bool, Optional[List[str]], bool) -> Path
    mem_path = ADC_DIR / "adc_samples.mem"
    csv_path = ADC_DIR / "adc_samples.csv"

    adc_source = "Unknown"
    hspice_bin = check_hspice()
    if hspice_bin and not from_raw and not use_cached_adc and SENSOR_PRESSURE_DIR.is_dir():
        times, values = run_hspice_afe_cosim(hspice_bin)
        adc_source = "Live Synopsys HSPICE AFE co-simulation (02_adc_interface/work/ms_afe_cosim.sp)"
        with mem_path.open("w", encoding="utf-8", newline="\n") as mem, csv_path.open("w", encoding="utf-8", newline="\n") as cf:
            writer = csv.writer(cf)
            writer.writerow([
                "sample_index", "time_s",
                "pressure_u2_code", "pressure_u1_code",
                "temperature_u2_code", "temperature_u1_code",
                "packed_hex",
            ])
            for idx in range(ADC_SAMPLE_COUNT):
                ts = idx * ADC_SAMPLE_PERIOD_S
                pos = bisect.bisect_left(times, ts)
                if pos <= 0:
                    v_tuple = values[0]
                elif pos >= len(times):
                    v_tuple = values[-1]
                elif abs(times[pos] - ts) < abs(ts - times[pos - 1]):
                    v_tuple = values[pos]
                else:
                    v_tuple = values[pos - 1]
                p_u2 = clamp_code(v_tuple[0] / ADC_VREF_V * 4096.0)
                p_u1 = clamp_code(v_tuple[1] / ADC_VREF_V * 4096.0)
                t_u2 = clamp_code(v_tuple[2] / ADC_VREF_V * 4096.0)
                t_u1 = clamp_code(v_tuple[3] / ADC_VREF_V * 4096.0)
                packed = ((t_u1 >> 4) << 24) | ((t_u2 >> 4) << 16) | ((p_u1 >> 4) << 8) | (p_u2 >> 4)
                mem.write("{:08x}\n".format(packed))
                writer.writerow([idx, "{:.12e}".format(ts), p_u2, p_u1, t_u2, t_u1, "{:08x}".format(packed)])
        print("      Generated {} live HSPICE ADC vectors into {}".format(ADC_SAMPLE_COUNT, csv_path))
        (ADC_DIR / "adc_source.txt").write_text(adc_source + "\n", encoding="utf-8")
        return mem_path

    if from_raw and PRESSURE_RAW.is_file() and TEMPERATURE_RAW.is_file():
        print("[STEP 02] Extracting 12-bit ADC samples from LTspice .raw waveforms...")
        adc_source = "LTspice .raw extraction"
        p_names, p_times, p_values = read_ltspice_raw(PRESSURE_RAW)
        t_names, t_times, t_values = read_ltspice_raw(TEMPERATURE_RAW)

        p_extras = []
        t_extras = []
        if extra_signals:
            p_set = set(n.lower() for n in p_names)
            t_set = set(n.lower() for n in t_names)
            for sig in extra_signals:
                sl = sig.lower()
                if sl.startswith("v(p_") or sl in ("v(mode)", "v(mode_bar)"):
                    if sl in p_set:
                        p_extras.append(sl)
                elif sl.startswith("v(t_") and sl in t_set:
                    t_extras.append(sl)

        with mem_path.open("w", encoding="utf-8", newline="\n") as mem, csv_path.open("w", encoding="utf-8", newline="\n") as cf:
            writer = csv.writer(cf)
            header = [
                "sample_index", "time_s",
                "pressure_u2_code", "pressure_u1_code",
                "temperature_u2_code", "temperature_u1_code",
                "packed_hex",
            ] + p_extras + t_extras
            writer.writerow(header)
            for idx in range(ADC_SAMPLE_COUNT):
                ts = idx * ADC_SAMPLE_PERIOD_S
                p_u2 = clamp_code(value_at(p_names, p_times, p_values, "V(p_adc_u2_code)", ts))
                p_u1 = clamp_code(value_at(p_names, p_times, p_values, "V(p_adc_u1_code)", ts))
                t_u2 = clamp_code(value_at(t_names, t_times, t_values, "V(t_adc_u2_code)", ts))
                t_u1 = clamp_code(value_at(t_names, t_times, t_values, "V(t_adc_u1_code)", ts))
                packed = ((t_u1 >> 4) << 24) | ((t_u2 >> 4) << 16) | ((p_u1 >> 4) << 8) | (p_u2 >> 4)
                row = [idx, "{:.12e}".format(ts), p_u2, p_u1, t_u2, t_u1, "{:08x}".format(packed)]
                for sig in p_extras:
                    row.append("{:.6f}".format(value_at(p_names, p_times, p_values, sig, ts)))
                for sig in t_extras:
                    row.append("{:.6f}".format(value_at(t_names, t_times, t_values, sig, ts)))
                mem.write("{:08x}\n".format(packed))
                writer.writerow(row)
        (ADC_DIR / "adc_source.txt").write_text(adc_source + "\n", encoding="utf-8")
        return mem_path

    if not csv_path.is_file():
        raise FileNotFoundError(
            "Missing ADC dataset {} (and no .raw files found).".format(csv_path)
        )

    print("[STEP 02] WARNING: Using cached analog ADC CSV dataset (live HSPICE not executed); synchronizing adc_samples.mem...")
    adc_source = "Cached CSV dataset (02_adc_interface/adc_samples.csv; live HSPICE not re-run)"
    with csv_path.open("r", encoding="utf-8") as cf, mem_path.open("w", encoding="utf-8", newline="\n") as mem:
        reader = csv.DictReader(cf)
        count = 0
        for row in reader:
            p_u2 = int(row["pressure_u2_code"])
            p_u1 = int(row["pressure_u1_code"])
            t_u2 = int(row["temperature_u2_code"])
            t_u1 = int(row["temperature_u1_code"])
            packed = ((t_u1 >> 4) << 24) | ((t_u2 >> 4) << 16) | ((p_u1 >> 4) << 8) | (p_u2 >> 4)
            mem.write("{:08x}\n".format(packed))
            count += 1
    if count == 0:
        raise RuntimeError("Cached ADC CSV {} has 0 data rows.".format(csv_path))
    (ADC_DIR / "adc_source.txt").write_text(adc_source + "\n", encoding="utf-8")
    print("      Synchronized {} ADC sample vectors into {}".format(count, mem_path))
    return mem_path


def run_vcs_pwm(adc_mem_path):
    # type: (Path) -> Path
    print("[STEP 03] Running Synopsys VCS PWM closed-loop simulation from ADC samples...")
    vcs_bin = check_vcs()
    if PWM_WORK_DIR.exists():
        shutil.rmtree(str(PWM_WORK_DIR))
    PWM_WORK_DIR.mkdir(parents=True, exist_ok=True)

    pwm_csv = PWM_DIR / "pwm_output.csv"
    simv_bin = PWM_WORK_DIR / "simv_pwm"
    run_command(
        [
            vcs_bin,
            "-full64",
            "-sverilog",
            "+v2k",
            "-timescale=1ns/1ps",
            str(DIGITAL_RTL),
            str(TB_PWM),
            "-top",
            "tb_pwm_from_adc",
            "-o",
            str(simv_bin),
        ],
        PWM_WORK_DIR,
        PWM_LOG_DIR,
        "03_vcs_pwm_compile.log",
    )
    run_command(
        [
            str(simv_bin),
            "+ADC_MEM={}".format(adc_mem_path),
            "+PWM_OUT={}".format(pwm_csv),
        ],
        PWM_WORK_DIR,
        PWM_LOG_DIR,
        "04_vcs_pwm_sim.log",
    )
    if not pwm_csv.is_file():
        raise FileNotFoundError("VCS PWM simulation did not create {}".format(pwm_csv))
    return pwm_csv


def write_summary():
    # type: () -> None
    print("[STEP 04] Generating summary and running mixed-signal telemetry analysis...")
    adc_csv = ADC_DIR / "adc_samples.csv"
    pwm_csv = PWM_DIR / "pwm_output.csv"
    summary = ANALYSIS_DIR / "mixed_signal_summary.txt"

    with adc_csv.open("r", encoding="utf-8") as f:
        adc_rows = list(csv.DictReader(f))
    pwm_rows = []
    if pwm_csv.is_file():
        with pwm_csv.open("r", encoding="utf-8") as f:
            pwm_rows = list(csv.DictReader(f))

    def code_range(field):
        vals = [int(row[field]) for row in adc_rows]
        return min(vals), max(vals)

    adc_src_file = ADC_DIR / "adc_source.txt"
    adc_source = adc_src_file.read_text(encoding="utf-8").strip() if adc_src_file.is_file() else "Existing 02_adc_interface/adc_samples.csv"

    with summary.open("w", encoding="utf-8", newline="\n") as f:
        f.write("Mixed-Signal Closed-Loop Verification Summary (Thesis 16)\n")
        f.write("=========================================================\n\n")
        f.write("Flow type:     File-based decoupled VCS + HSPICE co-simulation (not simultaneous AMS)\n")
        f.write("ADC source:    {}\n".format(adc_source))
        f.write("Control trace: {}\n".format(CONTROL_DIR / "control_trace.csv"))
        f.write("ADC samples:   {}\n".format(adc_csv))
        f.write("ADC memory:    {}\n".format(ADC_DIR / "adc_samples.mem"))
        f.write("PWM output:    {}\n\n".format(pwm_csv))
        f.write("ADC sample count: {}\n".format(len(adc_rows)))
        f.write("PWM row count:    {}\n\n".format(len(pwm_rows)))
        for field in (
            "pressure_u2_code",
            "pressure_u1_code",
            "temperature_u2_code",
            "temperature_u1_code",
        ):
            lo, hi = code_range(field)
            f.write("{}: {} to {}\n".format(field, lo, hi))

    analyze_script = ANALYSIS_DIR / "04_analyze_data.py"
    subprocess.run(
        [sys.executable, "-B", str(analyze_script), "--adc", str(adc_csv), "--pwm", str(pwm_csv), "--output", str(ANALYSIS_DIR)],
        check=True,
    )
    print("Done. Summary: {}".format(summary))


def parse_args():
    parser = argparse.ArgumentParser(
        description="Mixed-signal closed-loop automation flow for the 16-sensor ASIC."
    )
    parser.add_argument(
        "--step",
        choices=("all", "control", "adc", "pwm", "analyze"),
        default="all",
        help="Execute a specific numbered step or the full pipeline (default: all).",
    )
    parser.add_argument(
        "--from-raw",
        action="store_true",
        help="Re-extract ADC samples from LTspice .raw files if present.",
    )
    parser.add_argument(
        "--skip-vcs",
        action="store_true",
        help="Skip VCS simulations and only regenerate PWL/ADC/analysis reports.",
    )
    parser.add_argument(
        "--use-cached-adc",
        action="store_true",
        help="Use existing adc_samples.csv instead of running live HSPICE co-sim.",
    )
    parser.add_argument(
        "--signals",
        type=str,
        default=None,
        help="Optional extra LTspice signals when using --from-raw ('debug' or comma list).",
    )
    return parser.parse_args()


def main():
    args = parse_args()
    ensure_dirs()

    extra_signals = None
    if args.signals:
        if args.signals.lower() in ("debug", "all"):
            extra_signals = DEBUG_SIGNALS
        else:
            extra_signals = [s.strip() for s in args.signals.split(",") if s.strip()]

    if args.step in ("all", "control"):
        if not args.skip_vcs:
            trace_path = run_vcs_control_capture()
        else:
            trace_path = CONTROL_DIR / "control_trace.csv"
            if not trace_path.is_file():
                raise FileNotFoundError("--skip-vcs requires existing {}".format(trace_path))
            print("[STEP 01a] Skipping VCS control capture (using existing trace)")
        convert_control_trace_to_pwl(trace_path)

    if args.step in ("all", "adc"):
        adc_mem_path = prepare_adc_samples(from_raw=args.from_raw, extra_signals=extra_signals, use_cached_adc=args.use_cached_adc)
    else:
        adc_mem_path = ADC_DIR / "adc_samples.mem"

    if args.step in ("all", "pwm"):
        if not adc_mem_path.is_file():
            adc_mem_path = prepare_adc_samples(from_raw=args.from_raw, extra_signals=extra_signals, use_cached_adc=args.use_cached_adc)
        if not args.skip_vcs:
            run_vcs_pwm(adc_mem_path)
        else:
            print("[STEP 03] Skipping VCS PWM simulation")

    if args.step in ("all", "analyze"):
        write_summary()


if __name__ == "__main__":
    main()
