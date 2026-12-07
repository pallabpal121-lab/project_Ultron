#!/usr/bin/env python3
"""Parse Synopsys HSPICE measurement files (.ma0, .mt0) into a clean signoff report.
Compatible with Python 3.6+.
"""
import os
import re
import sys
from datetime import datetime

REPORT_DIR = os.path.dirname(os.path.abspath(__file__))
ANALOG_DIR = os.path.dirname(REPORT_DIR)

WORK_01 = os.path.join(ANALOG_DIR, "01_opamp_ac", "work")
WORK_02 = os.path.join(ANALOG_DIR, "02_opamp_temp_sweep", "work")
WORK_03 = os.path.join(ANALOG_DIR, "03_opamp_pvt", "work")
WORK_04 = os.path.join(ANALOG_DIR, "04_afe_pressure", "work")
WORK_05 = os.path.join(ANALOG_DIR, "05_afe_temperature_mux", "work")
os.makedirs(REPORT_DIR, exist_ok=True)


def parse_hspice_meas_table(filepath):
    """Parse HSPICE .ma0/.mt0 whitespace-wrapped measurement tables."""
    if not os.path.isfile(filepath):
        return []
    with open(filepath, "r", errors="ignore") as f:
        lines = [ln.rstrip("\r\n") for ln in f]

    # Skip first 3 header lines ($DATA1, .TITLE, etc.)
    body = []
    for ln in lines:
        if ln.startswith("$") or ln.startswith(".TITLE") or not ln.strip():
            continue
        body.append(ln)

    if not body:
        return []

    # First group of non-numeric tokens are column headers until first numeric row
    headers = []
    data_tokens = []
    in_data = False
    num_re = re.compile(r"^[+-]?(?:\d+\.?\d*|\.\d+)(?:[eEdD][+-]?\d+)?$|^failed$", re.I)

    for ln in body:
        toks = ln.split()
        if not in_data:
            if toks and all(num_re.match(t) for t in toks):
                in_data = True
                data_tokens.extend(toks)
            else:
                headers.extend(toks)
        else:
            data_tokens.extend(toks)

    if not headers or not data_tokens:
        return []

    ncols = len(headers)
    rows = []
    for i in range(0, len(data_tokens), ncols):
        chunk = data_tokens[i : i + ncols]
        if len(chunk) == ncols:
            rows.append(dict(zip(headers, chunk)))
    return rows


def check_lis_errors(work_dir, base_name):
    lis_path = os.path.join(work_dir, "{}.lis".format(base_name))
    if not os.path.isfile(lis_path):
        return False, "missing {}.lis".format(base_name)
    with open(lis_path, "r", errors="ignore") as f:
        txt = f.read()
    errs = re.findall(r"\*\*error\*\*.*", txt, re.I)
    if errs or "job aborted" in txt.lower():
        return False, errs[0] if errs else "job aborted"
    return True, "0 errors"


def main():
    failures = []
    lis_checks = [
        ("01_opamp_ac", WORK_01, "opamp_ac"),
        ("02_opamp_temp_sweep", WORK_02, "opamp_temp_sweep"),
        ("03_opamp_pvt", WORK_03, "opamp_pvt"),
        ("04_afe_pressure", WORK_04, "afe_pressure"),
        ("05_afe_temperature_mux", WORK_05, "afe_sensor_conditioning"),
    ]
    for stage, wdir, bname in lis_checks:
        ok, msg = check_lis_errors(wdir, bname)
        if not ok:
            failures.append("{}: {}".format(stage, msg))

    lines = [
        "========================================================================",
        "      THESIS 16 - ANALOG FRONT-END (AFE) HSPICE SIGN-OFF REPORT",
        "========================================================================",
        "Technology:   SCL 180nm High-Voltage CMOS (nhv / phv / res2t, VDDA=3.3V)",
        "Scope:        Pre-layout SPICE schematic simulation (no analog PEX deck)",
        "Generated:    {}".format(datetime.now().strftime("%Y-%m-%d %H:%M:%S")),
        "",
    ]

    # 1. Op-Amp Nominal AC
    ac_rows = parse_hspice_meas_table(os.path.join(WORK_01, "opamp_ac.ma0"))
    lines.append("1. Op-Amp Nominal AC Characterization (TT, 3.3 V, 25 C)")
    lines.append("------------------------------------------------------------------------")
    if ac_rows:
        r = ac_rows[0]
        lines.append("  DC Open-Loop Gain:  {} dB".format(r.get("dc_gain_db", "N/A")))
        lines.append("  Gain-Bandwidth:     {} Hz".format(r.get("gbw_hz", "N/A")))
        lines.append("  Phase Margin:       {} deg".format(r.get("phase_margin", "N/A")))
        lines.append("  Supply Current:     {} A".format(r.get("supply_current_a", r.get("supply_current_ua", "N/A"))))
    else:
        lines.append("  [MISSING] opamp_ac.ma0")
    lines.append("")

    # 2. Op-Amp Temperature Sweep
    temp_rows = parse_hspice_meas_table(os.path.join(WORK_02, "opamp_temp_sweep.ma0"))
    lines.append("2. Op-Amp Temperature Sweep (-40 C to +125 C)")
    lines.append("------------------------------------------------------------------------")
    if temp_rows:
        lines.append("  Temp (C)   | DC Gain (dB) | GBW (Hz)     | Phase Margin (deg)")
        for r in temp_rows:
            lines.append("  {:10s} | {:12s} | {:12s} | {}".format(
                r.get("temper", "?"), r.get("dc_gain_db", "?"),
                r.get("gbw_hz", "?"), r.get("phase_margin", "?")
            ))
    else:
        lines.append("  [MISSING] opamp_temp_sweep.ma0")
    lines.append("")

    # 3. Op-Amp PVT Corners (HSPICE .alter generates .ma0, .ma1, .ma2, ...)
    corner_files = [
        ("TT_3V3_25C",  "opamp_pvt.ma0"),
        ("SS_3V0_125C", "opamp_pvt.ma1"),
        ("FF_3V6_M40C", "opamp_pvt.ma2"),
    ]
    pvt_entries = []
    for cname, fname in corner_files:
        rows = parse_hspice_meas_table(os.path.join(WORK_03, fname))
        if rows:
            pvt_entries.append((cname, rows[0]))
    lines.append("3. Op-Amp PVT Corners (TT 3.3V/25C, SS 3.0V/125C, FF 3.6V/-40C)")
    lines.append("------------------------------------------------------------------------")
    if pvt_entries:
        lines.append("  Corner       | Temp (C) | DC Gain (dB) | GBW (Hz)     | PM (deg)   | I_DD (A)")
        for cname, r in pvt_entries:
            lines.append("  {:12s} | {:8s} | {:12s} | {:12s} | {:10s} | {}".format(
                cname, r.get("temper", "?"), r.get("dc_gain_db", "?"),
                r.get("gbw_hz", "?"), r.get("phase_margin", "?"),
                r.get("supply_current_a", "?")
            ))
    else:
        lines.append("  [MISSING] opamp_pvt.ma*")
    lines.append("")

    # 4. Pressure AFE
    press_rows = parse_hspice_meas_table(os.path.join(WORK_04, "afe_pressure.mt0"))
    lines.append("4. Pressure AFE Conditioning Stage (2.0x Gain, 12-bit ADC)")
    lines.append("------------------------------------------------------------------------")
    if press_rows:
        r = press_rows[0]
        lines.append("  U2 Vout @ 0.8V in:  {} V (Gain = {}x, ADC = {})".format(
            r.get("vout_p2_mid", "?"), r.get("gain_p2_mid", "?"), r.get("adc_p2_mid", "?")
        ))
        lines.append("  U1 Vout @ 1.2V in:  {} V (Gain = {}x, ADC = {})".format(
            r.get("vout_p1_mid", "?"), r.get("gain_p1_mid", "?"), r.get("adc_p1_mid", "?")
        ))
        lines.append("  U2 Max Output:      {} V".format(r.get("vout_p2_max", "?")))
    else:
        lines.append("  [MISSING] afe_pressure.mt0")
    lines.append("")

    # 5. Temperature AFE + Mux + Mode 0/1 Isolation
    cond_rows = parse_hspice_meas_table(os.path.join(WORK_05, "afe_sensor_conditioning.mt0"))
    lines.append("5. Temperature AFE + 8-to-2 Mux + Mode 0/1 U1 Isolation (10.0x Gain)")
    lines.append("------------------------------------------------------------------------")
    if cond_rows:
        r = cond_rows[0]
        lines.append("  Mode 0 (t=15 us):   U2={} V (ADC={}), U1={} V (ADC={})".format(
            r.get("vout_u2_m0", "?"), r.get("adc_u2_m0", "?"),
            r.get("vout_u1_m0", "?"), r.get("adc_u1_m0", "?")
        ))
        lines.append("  Mode 1 (t=150 us):  U2={} V (ADC={}), U1={} V (ADC={})".format(
            r.get("vout_u2_m1", "?"), r.get("adc_u2_m1", "?"),
            r.get("vout_u1_m1", "?"), r.get("adc_u1_m1", "?")
        ))
        lines.append("  U1 Isolation Settle:{} s".format(r.get("u1_settle_time", "?")))
    else:
        lines.append("  [MISSING] afe_sensor_conditioning.mt0")

    lines.append("")
    lines.append("========================================================================")
    lines.append("Overall Analog SPICE Status: {}".format("PASS (0 errors)" if not failures else "FAIL"))
    if failures:
        for item in failures:
            lines.append("  [FAIL] {}".format(item))
    lines.append("========================================================================")

    text = "\n".join(lines) + "\n"
    out_rpt = os.path.join(REPORT_DIR, "analog_characterization_summary.rpt")
    with open(out_rpt, "w") as f:
        f.write(text)
    print(text)
    if failures or not (ac_rows and temp_rows and pvt_entries and press_rows and cond_rows):
        sys.exit(1)


if __name__ == "__main__":
    main()
