#!/usr/bin/env python3
"""Parse Synopsys HSPICE measurement files (.ma0, .mt0) into a clean signoff report.
Fails explicitly if any required log/measurement file is missing or any .measure failed.
Compatible with Python 3.6+.
"""
import argparse
import os
import re
import sys
from datetime import datetime


def parse_hspice_meas_table(filepath):
    """Parse HSPICE .ma0/.mt0 whitespace-wrapped measurement tables."""
    if not os.path.isfile(filepath):
        return []
    with open(filepath, "r", errors="ignore") as f:
        lines = [ln.rstrip("\r\n") for ln in f]

    body = []
    for ln in lines:
        if ln.startswith("$") or ln.startswith(".TITLE") or not ln.strip():
            continue
        body.append(ln)

    if not body:
        return []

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
    if "job concluded" not in txt.lower():
        return False, "incomplete {}.lis (no 'job concluded')".format(base_name)
    return True, "0 errors"


def has_failed_measurements(rows):
    for row in rows:
        for k, v in row.items():
            if str(v).strip().lower() == "failed":
                return k
    return None


def generate_analog_summary(analog_dir):
    analog_dir = os.path.abspath(analog_dir)
    report_dir = os.path.join(analog_dir, "06_reports")
    os.makedirs(report_dir, exist_ok=True)

    work_01 = os.path.join(analog_dir, "01_opamp_ac", "work")
    work_02 = os.path.join(analog_dir, "02_opamp_temp_sweep", "work")
    work_03 = os.path.join(analog_dir, "03_opamp_pvt", "work")
    work_04 = os.path.join(analog_dir, "04_afe_pressure", "work")
    work_05 = os.path.join(analog_dir, "05_afe_temperature_mux", "work")
    work_05b = os.path.join(analog_dir, "05b_level_shifter_1v8_3v3", "work")

    failures = []
    lis_checks = [
        ("01_opamp_ac", work_01, "opamp_ac"),
        ("02_opamp_temp_sweep", work_02, "opamp_temp_sweep"),
        ("03_opamp_pvt", work_03, "opamp_pvt"),
        ("04_afe_pressure", work_04, "afe_pressure"),
        ("05_afe_temperature_mux", work_05, "afe_sensor_conditioning"),
        ("05b_level_shifter_1v8_3v3", work_05b, "level_shifter_1v8_3v3"),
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
        "Scope:        Pre-layout SPICE schematic simulation (behavioral E-source ADC;",
        "              no custom analog layout or analog PEX extraction).",
        "Generated:    {}".format(datetime.now().strftime("%Y-%m-%d %H:%M:%S")),
        "",
    ]

    # 1. Op-Amp Nominal AC
    ac_rows = parse_hspice_meas_table(os.path.join(work_01, "opamp_ac.ma0"))
    lines.append("1. Op-Amp Nominal AC Characterization (TT, 3.3 V, 25 C)")
    lines.append("------------------------------------------------------------------------")
    if ac_rows:
        r = ac_rows[0]
        bad_key = has_failed_measurements(ac_rows)
        if bad_key:
            failures.append("01_opamp_ac: measurement '{}' failed".format(bad_key))
        lines.append("  DC Open-Loop Gain:  {} dB".format(r.get("dc_gain_db", "N/A")))
        lines.append("  Gain-Bandwidth:     {} Hz".format(r.get("gbw_hz", "N/A")))
        lines.append("  Phase Margin:       {} deg".format(r.get("phase_margin", "N/A")))
        lines.append("  Supply Current:     {} A".format(r.get("supply_current_a", r.get("supply_current_ua", "N/A"))))
    else:
        lines.append("  [MISSING] opamp_ac.ma0")
        failures.append("01_opamp_ac: missing or empty opamp_ac.ma0")
    lines.append("")

    # 2. Op-Amp Temperature Sweep
    temp_rows = parse_hspice_meas_table(os.path.join(work_02, "opamp_temp_sweep.ma0"))
    lines.append("2. Op-Amp Temperature Sweep (-40 C to +125 C)")
    lines.append("------------------------------------------------------------------------")
    if temp_rows:
        bad_key = has_failed_measurements(temp_rows)
        if bad_key:
            failures.append("02_opamp_temp_sweep: measurement '{}' failed".format(bad_key))
        lines.append("  Temp (C)   | DC Gain (dB) | GBW (Hz)     | Phase Margin (deg)")
        for r in temp_rows:
            lines.append("  {:10s} | {:12s} | {:12s} | {}".format(
                r.get("temper", "?"), r.get("dc_gain_db", "?"),
                r.get("gbw_hz", "?"), r.get("phase_margin", "?")
            ))
    else:
        lines.append("  [MISSING] opamp_temp_sweep.ma0")
        failures.append("02_opamp_temp_sweep: missing or empty opamp_temp_sweep.ma0")
    lines.append("")

    # 3. Op-Amp PVT Corners
    corner_files = [
        ("TT_3V3_25C",  "opamp_pvt.ma0"),
        ("SS_3V0_125C", "opamp_pvt.ma1"),
        ("FF_3V6_M40C", "opamp_pvt.ma2"),
    ]
    pvt_entries = []
    for cname, fname in corner_files:
        rows = parse_hspice_meas_table(os.path.join(work_03, fname))
        if rows:
            bad_key = has_failed_measurements(rows)
            if bad_key:
                failures.append("03_opamp_pvt ({}): measurement '{}' failed".format(cname, bad_key))
            pvt_entries.append((cname, rows[0]))
        else:
            failures.append("03_opamp_pvt ({}): missing or empty {}".format(cname, fname))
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
    press_rows = parse_hspice_meas_table(os.path.join(work_04, "afe_pressure.mt0"))
    lines.append("4. Pressure AFE Conditioning Stage (2.0x Gain, behavioral 12-bit ADC)")
    lines.append("------------------------------------------------------------------------")
    if press_rows:
        r = press_rows[0]
        bad_key = has_failed_measurements(press_rows)
        if bad_key:
            failures.append("04_afe_pressure: measurement '{}' failed".format(bad_key))
        lines.append("  U2 Vout @ 0.8V in:  {} V (Gain = {}x, ADC = {})".format(
            r.get("vout_p2_mid", "?"), r.get("gain_p2_mid", "?"), r.get("adc_p2_mid", "?")
        ))
        lines.append("  U1 Vout @ 1.2V in:  {} V (Gain = {}x, ADC = {})".format(
            r.get("vout_p1_mid", "?"), r.get("gain_p1_mid", "?"), r.get("adc_p1_mid", "?")
        ))
        lines.append("  U2 Max Output:      {} V".format(r.get("vout_p2_max", "?")))
    else:
        lines.append("  [MISSING] afe_pressure.mt0")
        failures.append("04_afe_pressure: missing or empty afe_pressure.mt0")
    lines.append("")

    # 5. Temperature AFE + Mux + Mode 0/1 Isolation
    cond_rows = parse_hspice_meas_table(os.path.join(work_05, "afe_sensor_conditioning.mt0"))
    lines.append("5. Temperature AFE + 8-to-2 Mux + Mode 0/1 U1 Isolation (10.0x Gain)")
    lines.append("------------------------------------------------------------------------")
    if cond_rows:
        r = cond_rows[0]
        bad_key = has_failed_measurements(cond_rows)
        if bad_key:
            failures.append("05_afe_temperature_mux: measurement '{}' failed".format(bad_key))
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
        failures.append("05_afe_temperature_mux: missing or empty afe_sensor_conditioning.mt0")

    # 6. Custom 1.8 V <-> 3.3 V Boundary Level Shifters (L2H DCVS & H2L)
    ls_corners = [
        ("TT_1V8_3V3_25C",   "level_shifter_1v8_3v3.mt0"),
        ("SS_1V62_3V00_125C", "level_shifter_1v8_3v3.mt1"),
        ("FF_1V98_3V60_M40C", "level_shifter_1v8_3v3.mt2"),
    ]
    ls_entries = []
    for cname, fname in ls_corners:
        rows = parse_hspice_meas_table(os.path.join(work_05b, fname))
        if rows:
            bad_key = has_failed_measurements(rows)
            if bad_key:
                failures.append("05b_level_shifter_1v8_3v3 ({}): measurement '{}' failed".format(cname, bad_key))
            ls_entries.append((cname, rows[0]))
        else:
            failures.append("05b_level_shifter_1v8_3v3 ({}): missing or empty {}".format(cname, fname))
    lines.append("")
    lines.append("6. Boundary 1.8V <-> 3.3V Level Shifters (n18/p18 + nhv/phv, 50 fF load)")
    lines.append("------------------------------------------------------------------------")
    if ls_entries:
        lines.append("  Corner            | L2H tpLH (s) | L2H tpHL (s) | L2H VOH  | H2L tpLH (s) | H2L tpHL (s) | H2L VOH")
        for cname, r in ls_entries:
            lines.append("  {:17s} | {:12s} | {:12s} | {:8s} | {:12s} | {:12s} | {}".format(
                cname, r.get("l2h_tplh", "?"), r.get("l2h_tphl", "?"),
                r.get("l2h_voh", "?"), r.get("h2l_tplh", "?"),
                r.get("h2l_tphl", "?"), r.get("h2l_voh", "?")
            ))
    else:
        lines.append("  [MISSING] level_shifter_1v8_3v3.mt*")

    lines.append("")
    lines.append("========================================================================")
    lines.append("Overall Analog SPICE Status: {}".format("PASS (0 errors)" if not failures else "FAIL"))
    if failures:
        for item in failures:
            lines.append("  [FAIL] {}".format(item))
    lines.append("========================================================================")

    text = "\n".join(lines) + "\n"
    out_rpt = os.path.join(report_dir, "analog_characterization_summary.rpt")
    with open(out_rpt, "w") as f:
        f.write(text)
    return text, failures


def main():
    parser = argparse.ArgumentParser(description="Parse Analog HSPICE characterization results.")
    parser.add_argument(
        "--analog-dir",
        default=os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
        help="Path to the analog flow root directory.",
    )
    args = parser.parse_args()
    text, failures = generate_analog_summary(args.analog_dir)
    print(text)
    if failures:
        sys.exit(1)


if __name__ == "__main__":
    main()
