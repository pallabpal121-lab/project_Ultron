from __future__ import annotations

import argparse
import bisect
import csv
import shutil
import struct
import subprocess
import sys
from pathlib import Path


FLOW_DIR = Path(__file__).resolve().parents[1]
ARCHIVE_DIR = FLOW_DIR.parent
PROJECT_DIR = ARCHIVE_DIR / "01_vivado" / "project"
GENERATED_DIR = FLOW_DIR / "generated"
CONTROL_DIR = GENERATED_DIR / "control"
ADC_DIR = GENERATED_DIR / "adc"
REPORT_DIR = GENERATED_DIR / "reports"
LOG_DIR = GENERATED_DIR / "logs"
WORK_DIR = GENERATED_DIR / "vivado_work"

ASIC_RTL = PROJECT_DIR / "asic_16_sensor_project_6.srcs" / "sources_1" / "new" / "asic.v"
TB_CONTROL = FLOW_DIR / "vivado" / "tb_control_capture.v"
TB_PWM = FLOW_DIR / "vivado" / "tb_pwm_from_adc.v"

LTSPICE_EXE = Path(r"C:\Users\palla\AppData\Local\Programs\ADI\LTspice\LTspice.exe")
PRESSURE_ASC = ARCHIVE_DIR / "02_ltspice" / "schematics" / "asic_pressure.asc"
TEMPERATURE_ASC = ARCHIVE_DIR / "02_ltspice" / "schematics" / "asic_temperature.asc"
PRESSURE_RAW = PRESSURE_ASC.with_suffix(".raw")
TEMPERATURE_RAW = TEMPERATURE_ASC.with_suffix(".raw")

XVLOG = Path(r"C:\Xilinx\Vivado\2022.2\bin\xvlog.bat")
XELAB = Path(r"C:\Xilinx\Vivado\2022.2\bin\xelab.bat")
XSIM = Path(r"C:\Xilinx\Vivado\2022.2\bin\xsim.bat")

SIM_END_S = 200e-6
ADC_SAMPLE_PERIOD_S = 1e-6
ADC_SAMPLE_COUNT = int(SIM_END_S / ADC_SAMPLE_PERIOD_S)
PWL_STEP_EPS_S = 1e-12
LOGIC_HIGH_V = 5.0

# Default ADC code signals (always extracted)
DEFAULT_ADC_SIGNALS = [
    "V(p_adc_u2_code)",
    "V(p_adc_u1_code)",
    "V(t_adc_u2_code)",
    "V(t_adc_u1_code)",
]

# Extended debug signals (extracted with --signals=all or --signals=debug)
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


def ensure_dirs() -> None:
    for path in [CONTROL_DIR, ADC_DIR, REPORT_DIR, LOG_DIR, WORK_DIR]:
        path.mkdir(parents=True, exist_ok=True)


def run_command(cmd: list[str], cwd: Path, log_name: str) -> None:
    log_path = LOG_DIR / log_name
    with log_path.open("w", encoding="utf-8") as log:
        log.write("COMMAND: " + " ".join(cmd) + "\n\n")
        result = subprocess.run(
            cmd,
            cwd=str(cwd),
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            text=True,
        )
        log.write(result.stdout)
    if result.returncode != 0:
        raise RuntimeError(f"Command failed, see {log_path}")


def run_vivado_control_capture() -> Path:
    print("[1/6] Running Vivado RTL to capture sensor_sel control trace...")
    if WORK_DIR.exists():
        shutil.rmtree(WORK_DIR)
    WORK_DIR.mkdir(parents=True, exist_ok=True)

    trace_path = CONTROL_DIR / "control_trace.csv"
    if trace_path.exists():
        trace_path.unlink()

    run_command(
        [str(XVLOG), "-sv", str(ASIC_RTL), str(TB_CONTROL)],
        WORK_DIR,
        "01_xvlog_control.log",
    )
    run_command(
        [str(XELAB), "tb_control_capture", "-debug", "typical", "-s", "control_capture_sim"],
        WORK_DIR,
        "02_xelab_control.log",
    )
    run_command(
        [str(XSIM), "control_capture_sim", "-runall"],
        WORK_DIR,
        "03_xsim_control.log",
    )

    if not trace_path.exists():
        raise FileNotFoundError(f"Vivado did not create {trace_path}")
    return trace_path


def load_control_trace(trace_path: Path) -> list[tuple[float, int, int]]:
    rows: list[tuple[float, int, int]] = []
    with trace_path.open("r", encoding="utf-8") as f:
        reader = csv.DictReader(f)
        for row in reader:
            rows.append((float(row["time_s"]), int(row["mode"]), int(row["sensor_sel_hex"], 16)))
    if not rows:
        raise RuntimeError("Control trace is empty")

    if rows[0][0] > 0.0:
        rows.insert(0, (0.0, rows[0][1], rows[0][2]))
    if rows[-1][0] < SIM_END_S:
        rows.append((SIM_END_S, rows[-1][1], rows[-1][2]))
    return rows


def write_bit_pwl(path: Path, transitions: list[tuple[float, int]]) -> None:
    with path.open("w", encoding="utf-8", newline="\n") as f:
        prev_value = transitions[0][1]
        f.write(f"0.000000000000e+00 {prev_value * LOGIC_HIGH_V:.1f}\n")
        last_written_time = 0.0
        for time_s, value in transitions[1:]:
            time_s = max(0.0, min(SIM_END_S, time_s))
            before_s = max(0.0, time_s - PWL_STEP_EPS_S)
            if before_s > last_written_time:
                f.write(f"{before_s:.12e} {prev_value * LOGIC_HIGH_V:.1f}\n")
                last_written_time = before_s
            if time_s > last_written_time:
                f.write(f"{time_s:.12e} {value * LOGIC_HIGH_V:.1f}\n")
                last_written_time = time_s
            prev_value = value
        if SIM_END_S > last_written_time:
            f.write(f"{SIM_END_S:.12e} {prev_value * LOGIC_HIGH_V:.1f}\n")


def convert_control_trace_to_pwl(trace_path: Path) -> None:
    print("[2/6] Converting Vivado mode/sensor_sel trace into LTspice PWL control files...")
    rows = load_control_trace(trace_path)

    mode_transitions: list[tuple[float, int]] = []
    last_mode = None
    for time_s, mode, _sensor_sel in rows:
        if mode != last_mode:
            mode_transitions.append((time_s, mode))
            last_mode = mode
    write_bit_pwl(CONTROL_DIR / "mode_ctrl.txt", mode_transitions)
    write_bit_pwl(CONTROL_DIR / "mode_ctrl_inv.txt", [(time_s, 1 - mode) for time_s, mode in mode_transitions])

    for channel in range(8):
        pressure_transitions: list[tuple[float, int]] = []
        temperature_transitions: list[tuple[float, int]] = []

        last_pressure = None
        last_temperature = None

        for time_s, _mode, sensor_sel in rows:
            pressure_value = (sensor_sel >> channel) & 1
            temperature_value = (sensor_sel >> (channel + 8)) & 1

            if pressure_value != last_pressure:
                pressure_transitions.append((time_s, pressure_value))
                last_pressure = pressure_value

            if temperature_value != last_temperature:
                temperature_transitions.append((time_s, temperature_value))
                last_temperature = temperature_value

        write_bit_pwl(CONTROL_DIR / f"pressure_sel{channel}.txt", pressure_transitions)
        write_bit_pwl(CONTROL_DIR / f"temperature_sel{channel}.txt", temperature_transitions)


def run_ltspice() -> None:
    print("[3/6] Running LTspice pressure and temperature schematics...")
    import shutil
    import platform
    import os
    
    is_linux = platform.system() == "Linux"
    wine_exe = shutil.which("wine-stable") or shutil.which("wine")
    
    PRESSURE_NET = PRESSURE_ASC.with_suffix(".net")
    TEMPERATURE_NET = TEMPERATURE_ASC.with_suffix(".net")
    
    if is_linux and wine_exe:
        ltspice_path = "/home/pallab-pal/.wine/dosdevices/c:/Program Files/LTC/LTspiceXVII/XVIIx64.exe"
        win_p = "Z:" + str(PRESSURE_NET).replace("/", "\\")
        win_t = "Z:" + str(TEMPERATURE_NET).replace("/", "\\")
        cmd_p = [wine_exe, ltspice_path, "-b", win_p]
        cmd_t = [wine_exe, ltspice_path, "-b", win_t]
        if "DISPLAY" not in os.environ:
            os.environ["DISPLAY"] = ":0"
    else:
        cmd_p = [str(LTSPICE_EXE), "-b", str(PRESSURE_NET)]
        cmd_t = [str(LTSPICE_EXE), "-b", str(TEMPERATURE_NET)]
        
    run_command(cmd_p, PRESSURE_ASC.parent, "04_ltspice_pressure.log")
    run_command(cmd_t, TEMPERATURE_ASC.parent, "05_ltspice_temperature.log")
    if not PRESSURE_RAW.exists():
        raise FileNotFoundError(PRESSURE_RAW)
    if not TEMPERATURE_RAW.exists():
        raise FileNotFoundError(TEMPERATURE_RAW)


def read_ltspice_raw(path: Path) -> tuple[list[str], list[float], list[tuple[float, ...]]]:
    """Parse an LTspice binary .raw file.

    Returns:
        names: list of lowercase variable names (first is always 'time')
        times: list of time points (float seconds)
        values: list of tuples, one per time point, containing all non-time variables
    """
    data = path.read_bytes()
    marker = None
    marker_start = -1
    for candidate in ["Binary:\n".encode("utf-16le"), "Binary:\r\n".encode("utf-16le")]:
        marker_start = data.find(candidate)
        if marker_start >= 0:
            marker = candidate
            break
    if marker is None:
        raise RuntimeError(f"Could not find LTspice binary marker in {path}")

    header = data[: marker_start + len(marker)].decode("utf-16le", errors="ignore")
    body = data[marker_start + len(marker) :]

    names: list[str] = []
    point_count = 0
    for line in header.splitlines():
        if line.startswith("No. Points:"):
            point_count = int(line.split(":", 1)[1].strip())
        parts = line.strip().split()
        if len(parts) >= 3 and parts[0].isdigit():
            names.append(parts[1].lower())

    times: list[float] = []
    values: list[tuple[float, ...]] = []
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


def list_available_signals(names: list[str]) -> list[str]:
    """Return all available signal names from raw file (excluding 'time')."""
    return [n for n in names if n != "time"]


def validate_signals(names: list[str], requested: list[str]) -> list[str]:
    """Validate requested signals exist in the raw file. Print available signals on error."""
    available = set(n.lower() for n in names)
    missing = []
    for sig in requested:
        if sig.lower() not in available:
            missing.append(sig)

    if missing:
        avail_list = list_available_signals(names)
        print(f"\nERROR: The following signals were not found in the raw file:")
        for m in missing:
            print(f"  - {m}")
        print(f"\nAvailable signals ({len(avail_list)}):")
        for a in avail_list:
            print(f"  {a}")
        raise KeyError(f"Missing signals: {missing}")

    return requested


def value_at(names: list[str], times: list[float], values: list[tuple[float, ...]], signal: str, target_s: float) -> float:
    signal = signal.lower()
    if signal not in names:
        raise KeyError(f"{signal} not found in raw file")
    var_index = names.index(signal)
    value_index = var_index - 1

    pos = bisect.bisect_left(times, target_s)
    if pos <= 0:
        return values[0][value_index]
    if pos >= len(times):
        return values[-1][value_index]

    before = pos - 1
    if abs(times[pos] - target_s) < abs(target_s - times[before]):
        return values[pos][value_index]
    return values[before][value_index]


def clamp_code(raw_value: float) -> int:
    code = int(round(raw_value))
    return max(0, min(4095, code))


def extract_adc_to_vivado_files(extra_signals: list[str] | None = None) -> None:
    """Extract LTspice ADC codes and optionally extra analog signals.

    Args:
        extra_signals: Additional signals to extract from raw files (e.g., 'V(p_u1_in)').
                       These are added as extra columns in the CSV.
    """
    print("[4/6] Extracting LTspice ADC codes and creating Vivado adc_samples.mem...")
    p_names, p_times, p_values = read_ltspice_raw(PRESSURE_RAW)
    t_names, t_times, t_values = read_ltspice_raw(TEMPERATURE_RAW)

    # Validate extra signals if requested
    pressure_extras: list[str] = []
    temperature_extras: list[str] = []
    if extra_signals:
        for sig in extra_signals:
            sig_lower = sig.lower()
            if sig_lower.startswith("v(p_"):
                if sig_lower in [n.lower() for n in p_names]:
                    pressure_extras.append(sig_lower)
                else:
                    print(f"  WARNING: {sig} not found in pressure raw file, skipping")
            elif sig_lower.startswith("v(t_"):
                if sig_lower in [n.lower() for n in t_names]:
                    temperature_extras.append(sig_lower)
                else:
                    print(f"  WARNING: {sig} not found in temperature raw file, skipping")
            elif sig_lower in ("v(mode)", "v(mode_bar)"):
                # Mode signals exist in both raw files; extract from pressure
                if sig_lower in [n.lower() for n in p_names]:
                    pressure_extras.append(sig_lower)
                else:
                    print(f"  WARNING: {sig} not found in pressure raw file, skipping")
            else:
                print(f"  WARNING: Cannot determine source for {sig}, skipping")

    mem_path = ADC_DIR / "adc_samples.mem"
    csv_path = ADC_DIR / "adc_samples.csv"

    with mem_path.open("w", encoding="utf-8", newline="\n") as mem, csv_path.open("w", encoding="utf-8", newline="\n") as csv_file:
        writer = csv.writer(csv_file)

        # Build header
        header = [
            "sample_index",
            "time_s",
            "pressure_u2_code",
            "pressure_u1_code",
            "temperature_u2_code",
            "temperature_u1_code",
            "packed_hex",
        ]
        for sig in pressure_extras:
            header.append(sig)
        for sig in temperature_extras:
            header.append(sig)
        writer.writerow(header)

        for sample_index in range(ADC_SAMPLE_COUNT):
            sample_time = sample_index * ADC_SAMPLE_PERIOD_S

            p_u2 = clamp_code(value_at(p_names, p_times, p_values, "V(p_adc_u2_code)", sample_time))
            p_u1 = clamp_code(value_at(p_names, p_times, p_values, "V(p_adc_u1_code)", sample_time))
            t_u2 = clamp_code(value_at(t_names, t_times, t_values, "V(t_adc_u2_code)", sample_time))
            t_u1 = clamp_code(value_at(t_names, t_times, t_values, "V(t_adc_u1_code)", sample_time))

            packed = ((t_u1 >> 4) << 24) | ((t_u2 >> 4) << 16) | ((p_u1 >> 4) << 8) | (p_u2 >> 4)

            row = [sample_index, f"{sample_time:.12e}", p_u2, p_u1, t_u2, t_u1, f"{packed:08x}"]

            # Append extra signal values
            for sig in pressure_extras:
                val = value_at(p_names, p_times, p_values, sig, sample_time)
                row.append(f"{val:.6f}")
            for sig in temperature_extras:
                val = value_at(t_names, t_times, t_values, sig, sample_time)
                row.append(f"{val:.6f}")

            mem.write(f"{packed:08x}\n")
            writer.writerow(row)

    if pressure_extras or temperature_extras:
        print(f"  Extracted {len(pressure_extras)} pressure + {len(temperature_extras)} temperature extra signals")


def run_vivado_pwm() -> None:
    print("[5/6] Running Vivado PWM simulation using LTspice ADC samples...")
    run_command(
        [str(XVLOG), "-sv", str(ASIC_RTL), str(TB_PWM)],
        WORK_DIR,
        "06_xvlog_pwm.log",
    )
    run_command(
        [str(XELAB), "tb_pwm_from_adc", "-debug", "typical", "-s", "pwm_from_adc_sim"],
        WORK_DIR,
        "07_xelab_pwm.log",
    )
    run_command(
        [str(XSIM), "pwm_from_adc_sim", "-runall"],
        WORK_DIR,
        "08_xsim_pwm.log",
    )


def write_summary() -> None:
    print("[6/6] Writing summary report...")
    adc_csv = ADC_DIR / "adc_samples.csv"
    pwm_csv = REPORT_DIR / "pwm_output.csv"
    summary = REPORT_DIR / "mixed_signal_summary.txt"

    adc_rows = list(csv.DictReader(adc_csv.open("r", encoding="utf-8")))
    pwm_rows = list(csv.DictReader(pwm_csv.open("r", encoding="utf-8"))) if pwm_csv.exists() else []

    def code_range(field: str) -> tuple[int, int]:
        vals = [int(row[field]) for row in adc_rows]
        return min(vals), max(vals)

    with summary.open("w", encoding="utf-8", newline="\n") as f:
        f.write("Mixed-Signal File-Based Automation Summary\n")
        f.write("=========================================\n\n")
        f.write(f"Control trace: {CONTROL_DIR / 'control_trace.csv'}\n")
        f.write(f"ADC samples:   {adc_csv}\n")
        f.write(f"ADC memory:    {ADC_DIR / 'adc_samples.mem'}\n")
        f.write(f"PWM output:    {pwm_csv}\n\n")
        f.write(f"ADC sample count: {len(adc_rows)}\n")
        f.write(f"PWM row count:    {len(pwm_rows)}\n\n")
        for field in [
            "pressure_u2_code",
            "pressure_u1_code",
            "temperature_u2_code",
            "temperature_u1_code",
        ]:
            lo, hi = code_range(field)
            f.write(f"{field}: {lo} to {hi}\n")

    print(f"Done. Summary: {summary}")


def generate_plots() -> None:
    """Generate matplotlib plots from ADC and PWM CSV data."""
    try:
        import matplotlib
        matplotlib.use("Agg")
        import matplotlib.pyplot as plt
        import matplotlib.ticker as ticker
    except ImportError:
        print("ERROR: matplotlib is required for --plot. Install with: pip install matplotlib")
        return

    print("\n[PLOT] Generating waveform plots...")

    adc_csv = ADC_DIR / "adc_samples.csv"
    pwm_csv = REPORT_DIR / "pwm_output.csv"
    plot_dir = REPORT_DIR / "plots"
    plot_dir.mkdir(parents=True, exist_ok=True)

    # Load ADC data
    adc_rows = list(csv.DictReader(adc_csv.open("r", encoding="utf-8")))
    time_us = [float(r["time_s"]) * 1e6 for r in adc_rows]
    p_u2 = [int(r["pressure_u2_code"]) for r in adc_rows]
    p_u1 = [int(r["pressure_u1_code"]) for r in adc_rows]
    t_u2 = [int(r["temperature_u2_code"]) for r in adc_rows]
    t_u1 = [int(r["temperature_u1_code"]) for r in adc_rows]

    mode_switch_us = 100.0  # Mode switches at sample 100 = 100 us

    # ---- Plot 1: All ADC Codes vs Time ----
    fig, axes = plt.subplots(2, 1, figsize=(14, 8), sharex=True)
    fig.suptitle("ADC Codes vs. Time (Mode 0 → Mode 1)", fontsize=14, fontweight="bold")

    axes[0].plot(time_us, p_u2, label="Pressure U2", color="#2196F3", linewidth=1.2)
    axes[0].plot(time_us, p_u1, label="Pressure U1", color="#FF9800", linewidth=1.2)
    axes[0].axvline(x=mode_switch_us, color="red", linestyle="--", alpha=0.7, label="Mode switch")
    axes[0].set_ylabel("ADC Code")
    axes[0].set_title("Pressure ADC Channels")
    axes[0].legend(loc="upper right")
    axes[0].grid(True, alpha=0.3)
    axes[0].set_ylim(-100, 4200)

    axes[1].plot(time_us, t_u2, label="Temperature U2", color="#4CAF50", linewidth=1.2)
    axes[1].plot(time_us, t_u1, label="Temperature U1", color="#9C27B0", linewidth=1.2)
    axes[1].axvline(x=mode_switch_us, color="red", linestyle="--", alpha=0.7, label="Mode switch")
    axes[1].set_xlabel("Time (µs)")
    axes[1].set_ylabel("ADC Code")
    axes[1].set_title("Temperature ADC Channels")
    axes[1].legend(loc="upper right")
    axes[1].grid(True, alpha=0.3)
    axes[1].set_ylim(-100, 4200)

    plt.tight_layout()
    fig.savefig(plot_dir / "adc_codes_vs_time.png", dpi=150, bbox_inches="tight")
    plt.close(fig)
    print(f"  Saved: {plot_dir / 'adc_codes_vs_time.png'}")

    # ---- Plot 2: Mode 0 vs Mode 1 comparison ----
    fig, axes = plt.subplots(1, 2, figsize=(14, 5))
    fig.suptitle("ADC Code Statistics: Mode 0 vs Mode 1", fontsize=14, fontweight="bold")

    # Mode 0 data (samples 0-99)
    m0_end = min(100, len(p_u2))
    m0_data = {
        "P_U2": p_u2[:m0_end], "P_U1": p_u1[:m0_end],
        "T_U2": t_u2[:m0_end], "T_U1": t_u1[:m0_end]
    }
    m0_means = [sum(v)/len(v) for v in m0_data.values()]
    m0_labels = list(m0_data.keys())

    # Mode 1 data (samples 100-199)
    m1_data = {
        "P_U2": p_u2[m0_end:], "P_U1": p_u1[m0_end:],
        "T_U2": t_u2[m0_end:], "T_U1": t_u1[m0_end:]
    }
    m1_means = [sum(v)/max(1, len(v)) for v in m1_data.values()]

    x = range(len(m0_labels))
    width = 0.35

    axes[0].bar([i - width/2 for i in x], m0_means, width, label="Mode 0", color="#2196F3", alpha=0.8)
    axes[0].bar([i + width/2 for i in x], m1_means, width, label="Mode 1", color="#FF5722", alpha=0.8)
    axes[0].set_xticks(list(x))
    axes[0].set_xticklabels(m0_labels)
    axes[0].set_ylabel("Mean ADC Code")
    axes[0].set_title("Mean ADC Code by Channel")
    axes[0].legend()
    axes[0].grid(True, alpha=0.3, axis="y")

    # Mode 1: U1 should be near zero
    axes[1].bar(["P_U1 (Mode 1)", "T_U1 (Mode 1)"],
                [sum(p_u1[m0_end:])/max(1, len(p_u1[m0_end:])),
                 sum(t_u1[m0_end:])/max(1, len(t_u1[m0_end:]))],
                color=["#FF9800", "#9C27B0"], alpha=0.8)
    axes[1].set_ylabel("Mean ADC Code")
    axes[1].set_title("U1 Channels in Mode 1 (should be ≈0)")
    axes[1].grid(True, alpha=0.3, axis="y")

    plt.tight_layout()
    fig.savefig(plot_dir / "adc_mode_comparison.png", dpi=150, bbox_inches="tight")
    plt.close(fig)
    print(f"  Saved: {plot_dir / 'adc_mode_comparison.png'}")

    # ---- Plot 3: PWM activity ----
    if pwm_csv.exists():
        pwm_rows = list(csv.DictReader(pwm_csv.open("r", encoding="utf-8")))
        pwm_time_us = [float(r["time_s"]) * 1e6 for r in pwm_rows]
        pwm_bits = []
        for r in pwm_rows:
            bits = r["pwm_out"]
            pwm_bits.append([int(b) for b in bits.zfill(4)])

        fig, axes = plt.subplots(4, 1, figsize=(14, 8), sharex=True)
        fig.suptitle("PWM Output Waveforms", fontsize=14, fontweight="bold")

        colors = ["#2196F3", "#FF9800", "#4CAF50", "#9C27B0"]
        for ch in range(4):
            ch_data = [b[3 - ch] for b in pwm_bits]  # bit order: MSB first in string
            axes[ch].step(pwm_time_us, ch_data, where="post", color=colors[ch], linewidth=1.2)
            axes[ch].axvline(x=mode_switch_us, color="red", linestyle="--", alpha=0.5)
            axes[ch].set_ylabel(f"PWM[{ch}]")
            axes[ch].set_ylim(-0.1, 1.3)
            axes[ch].set_yticks([0, 1])
            axes[ch].grid(True, alpha=0.3)

        axes[3].set_xlabel("Time (µs)")
        plt.tight_layout()
        fig.savefig(plot_dir / "pwm_waveforms.png", dpi=150, bbox_inches="tight")
        plt.close(fig)
        print(f"  Saved: {plot_dir / 'pwm_waveforms.png'}")

    print(f"[PLOT] All plots saved to: {plot_dir}")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Mixed-signal file-based automation flow for the 16-sensor ASIC.",
        epilog="Example: python run_mixed_signal_flow.py --plot --signals=debug",
    )
    parser.add_argument(
        "--plot",
        action="store_true",
        help="Generate matplotlib waveform plots after extraction.",
    )
    parser.add_argument(
        "--signals",
        type=str,
        default=None,
        help=(
            "Extra signals to extract from LTspice raw files. Options:\n"
            "  'debug' - extract all debug signals (U1/U2 inputs/outputs, mode)\n"
            "  'all'   - same as debug\n"
            "  Comma-separated list of signal names, e.g., 'V(p_u1_in),V(t_u2_out)'"
        ),
    )
    parser.add_argument(
        "--skip-vivado",
        action="store_true",
        help="Skip Vivado simulations (use existing control trace and ADC data).",
    )
    parser.add_argument(
        "--skip-ltspice",
        action="store_true",
        help="Skip LTspice simulations (use existing raw files).",
    )
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    ensure_dirs()

    # Determine extra signals
    extra_signals: list[str] | None = None
    if args.signals:
        if args.signals.lower() in ("debug", "all"):
            extra_signals = DEBUG_SIGNALS
        else:
            extra_signals = [s.strip() for s in args.signals.split(",")]

    if not args.skip_vivado:
        trace_path = run_vivado_control_capture()
        convert_control_trace_to_pwl(trace_path)
    else:
        trace_path = CONTROL_DIR / "control_trace.csv"
        if not trace_path.exists():
            print("ERROR: --skip-vivado requires existing control_trace.csv")
            sys.exit(1)
        print("[1/6] Skipping Vivado control capture (using existing trace)")
        convert_control_trace_to_pwl(trace_path)

    if not args.skip_ltspice:
        run_ltspice()
    else:
        if not PRESSURE_RAW.exists() or not TEMPERATURE_RAW.exists():
            print("ERROR: --skip-ltspice requires existing .raw files")
            sys.exit(1)
        print("[3/6] Skipping LTspice simulations (using existing raw files)")

    extract_adc_to_vivado_files(extra_signals=extra_signals)

    if not args.skip_vivado:
        run_vivado_pwm()
    else:
        print("[5/6] Skipping Vivado PWM simulation")

    write_summary()

    if args.plot:
        generate_plots()


if __name__ == "__main__":
    main()
