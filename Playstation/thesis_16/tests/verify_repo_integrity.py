#!/usr/bin/env python3
"""Repository integrity, path consistency, and summary-hardening test suite.

Run from Playstation/thesis_16/:
    python3 -B tests/verify_repo_integrity.py
"""
import importlib.util
import os
import re
import subprocess
import sys
import tempfile
from pathlib import Path

REPO_THESIS_DIR = Path(__file__).resolve().parents[1]
DIGITAL_DIR = REPO_THESIS_DIR / "digital"
ANALOG_DIR = REPO_THESIS_DIR / "analog"
MIXED_SIGNAL_DIR = REPO_THESIS_DIR / "mixed_signal"
SOURCE_EDA_PATH = REPO_THESIS_DIR.parents[1] / "source_eda.sh"


def load_module(name, path):
    spec = importlib.util.spec_from_file_location(name, str(path))
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def test_paths_and_symlinks():
    assert SOURCE_EDA_PATH.is_file(), "Expected source_eda.sh at {}".format(SOURCE_EDA_PATH)

    # Ensure domain Makefiles/scripts do not instruct 'source ../../source_eda.sh' from domain dirs
    bad_ref = "source ../../source_eda.sh"
    for domain_dir in (DIGITAL_DIR, ANALOG_DIR, MIXED_SIGNAL_DIR):
        for rel in ("Makefile", "README.md", "00_scripts/run_mixed_signal_flow.py"):
            p = domain_dir / rel
            if p.is_file():
                txt = p.read_text(encoding="utf-8", errors="ignore")
                assert bad_ref not in txt.lower(), "Broken relative source_eda path in {}".format(p)

    # Verify design_setup.tcl symlinks across all digital stages
    canonical_setup = (DIGITAL_DIR / "00_config" / "design_setup.tcl").resolve()
    assert canonical_setup.is_file()
    for stage in (
        "02_lint_cdc",
        "03_synthesis",
        "04_dft",
        "05_atpg",
        "06_pnr",
        "07_extraction",
        "08_sta",
        "09_physical_verification",
        "10b_equivalence",
    ):
        link = DIGITAL_DIR / stage / "config" / "design_setup.tcl"
        assert link.is_symlink(), "Missing symlink: {}".format(link)
        assert link.resolve() == canonical_setup, "Broken symlink target: {}".format(link)

    # Verify documented key files exist
    for rel in (
        "Makefile",
        "README.md",
        ".gitignore",
        "docs/architecture_and_signoff.md",
        "digital/00_rtl/asic.v",
        "digital/00_constraints/asic.sdc",
        "digital/00_config/asic.upf",
        "digital/00_config/design_setup.tcl",
        "digital/00_config/power_plan.tcl",
        "digital/00_dv/tb/top.sv",
        "digital/00_dv/tb/top_afe.sv",
        "digital/00_dv/tb/asic_if.sv",
        "digital/00_dv/tb/afe_if.sv",
        "digital/00_dv/tests/asic_test_pkg.sv",
        "digital/00_dv/tests/asic_afe_test_pkg.sv",
        "digital/00_dv/tests/asic_behavioral_afe_test.sv",
        "mixed_signal/00_rtl/analog_afe_bb.v",
        "mixed_signal/00_rtl/chip_top.v",
        "mixed_signal/00_rtl/chip_top.upf",
        "mixed_signal/00_rtl/chip_pad_top.v",
        "mixed_signal/00_testbenches/afe_adc_behavioral_model.sv",
        "mixed_signal/00_testbenches/tb_asic_behavioral_afe.sv",
        "analog/05b_level_shifter_1v8_3v3/05b_level_shifter_1v8_3v3.sp",
        "analog/05b_run_level_shifter.sh",
    ):
        assert (REPO_THESIS_DIR / rel).is_file(), "Missing expected file: {}".format(rel)


def test_pdk_path_parameterization():
    # Active scripts and SPICE decks must resolve via SCL180_PDK (at most fallback default allowed)
    checked_files = [
        DIGITAL_DIR / "00_config" / "design_setup.tcl",
        DIGITAL_DIR / "00_preflight_check.sh",
        DIGITAL_DIR / "09_physical_verification" / "scripts" / "run_stage.tcl",
        MIXED_SIGNAL_DIR / "00_scripts" / "run_mixed_signal_flow.py",
        MIXED_SIGNAL_DIR / "05_chip_gds_integration" / "05_view_chip_layout.sh",
    ] + sorted(ANALOG_DIR.glob("0[1-5]*_*/0[1-5]*.sp"))

    for path in checked_files:
        txt = path.read_text(encoding="utf-8", errors="ignore")
        if path.suffix == ".sp":
            assert "/home/user17" not in txt, "Hardcoded /home/user17 path in {}".format(path)
            assert "$SCL180_PDK" in txt, "Expected $SCL180_PDK in {}".format(path)
        else:
            assert "SCL180_PDK" in txt, "Expected SCL180_PDK parameterization in {}".format(path)
            # Only fallback assignment lines should mention /home/user17
            for lineno, line in enumerate(txt.splitlines(), 1):
                if "/home/user17" in line:
                    assert any(tok in line for tok in ("SCL180_PDK", "_pdk")), (
                        "Unparameterized /home/user17 path at {}:{}".format(path, lineno)
                    )


def test_pure_digital_uvm_isolation_and_single_rail_truth():
    asic_if = (DIGITAL_DIR / "00_dv" / "tb" / "asic_if.sv").read_text(encoding="utf-8")
    assert "afe_data_valid" not in asic_if
    assert "afe_digital_data" not in asic_if

    test_pkg = (DIGITAL_DIR / "00_dv" / "tests" / "asic_test_pkg.sv").read_text(encoding="utf-8")
    assert "asic_behavioral_afe_test" not in test_pkg

    # Verify tsl18fs120 stdcell Verilog has 0 MV/UPF cells (note: aon211* is a combinational AND-OR-NOR gate)
    scl_v = DIGITAL_DIR / "00_lib" / "tsl18fs120_scl.v"
    if scl_v.is_file():
        modules = re.findall(r"^\s*module\s+(\S+)", scl_v.read_text(errors="ignore"), re.M)
        mv_hits = [m for m in modules if re.search(r"^(?:lvl|level|iso|clamp|psw|hdr|ftr|ret|aon(?:buf|inv)|mtcmos)", m, re.I)]
        assert not mv_hits, "Unexpected MV cells found in tsl18fs120: {}".format(mv_hits)

    # Verify UPF is not invoked by synthesis/DFT/PnR/STA scripts
    for tcl_path in DIGITAL_DIR.glob("0[2-9]_*/scripts/*.tcl"):
        txt = tcl_path.read_text(encoding="utf-8", errors="ignore")
        assert "read_upf" not in txt and "load_upf" not in txt, "Unexpected UPF load in {}".format(tcl_path)

    # Verify structural chip_top has no non-synthesizable cross-hierarchy references and UPF uses 2.1 supply sets
    chip_top_v = (MIXED_SIGNAL_DIR / "00_rtl" / "chip_top.v").read_text(encoding="utf-8")
    assert "u_digital_core.u_ctrl" not in chip_top_v, "Non-synthesizable hierarchical reference remains in chip_top.v"
    for upf_path in (DIGITAL_DIR / "00_config" / "asic.upf", MIXED_SIGNAL_DIR / "00_rtl" / "chip_top.upf"):
        upf_txt = upf_path.read_text(encoding="utf-8")
        assert "create_supply_set" in upf_txt, "Expected UPF 2.1 supply sets in {}".format(upf_path)


def _create_passing_digital_fixture(root):
    # Create synthetic passing reports/logs/deliverables across stages 01..10 & 12
    dirs = [
        "01_simulation/logs",
        "01_simulation/reports/coverage_text",
        "02_lint_cdc/logs",
        "02_lint_cdc/reports",
        "03_synthesis/reports",
        "03_synthesis/outputs",
        "04_dft/reports/05_finish",
        "04_dft/outputs",
        "05_atpg/reports/finish",
        "05_atpg/logs",
        "05_atpg/outputs",
        "06_pnr/reports/finish",
        "06_pnr/outputs",
        "07_extraction/reports",
        "07_extraction/outputs",
        "08_sta/reports",
        "08_sta/outputs",
        "09_physical_verification/reports",
        "10_gls/logs",
        "10b_equivalence/logs",
        "10b_equivalence/reports",
        "11_reports",
        "12_outputs",
    ]
    for d in dirs:
        (root / d).mkdir(parents=True, exist_ok=True)

    (root / "01_simulation/logs/vcs_sim.log").write_text("Total checks : 19\nTotal errors : 0\nRESULT: PASS\n")
    (root / "01_simulation/logs/uvm_default.log").write_text("UVM_ERROR :    0\nUVM_FATAL :    0\n")
    (root / "01_simulation/logs/uvm_run.log").write_text(
        "Overall Functional Coverage: 100.00 %\nUVM_ERROR :    0\nUVM_FATAL :    0\n"
    )
    (root / "01_simulation/reports/coverage_text/dashboard.txt").write_text(
        "SCORE  LINE   COND   TOGGLE FSM    BRANCH GROUP\n 97.03  98.73  95.21  93.43 --      97.80 100.00\n"
    )
    (root / "02_lint_cdc/logs/vc_static.log").write_text(
        "Domains:  1\ncheck_cdc command resulted in 0 Error, 0 Warning, 0 Info message(s)\n"
    )
    (root / "02_lint_cdc/reports/lint_summary.rpt").write_text("  Total                              0         0         0         0\n")
    (root / "02_lint_cdc/reports/cdc_summary.rpt").write_text("  Total                    0         0         0         0\n")
    (root / "03_synthesis/reports/03_area.rpt").write_text("Number of cells: 743\nTotal cell area: 21463.41\n")
    (root / "03_synthesis/reports/03_power.rpt").write_text("Total Dynamic Power = 213.5419 uW\n")
    (root / "04_dft/reports/05_finish/scan_chains.rpt").write_text("I 1 172 test_si test_so test_se clk -\n")
    (root / "04_dft/reports/05_finish/scan_cells.rpt").write_text("")
    (root / "04_dft/reports/05_finish/area.rpt").write_text("Number of cells: 753\nTotal cell area: 26960.82\n")
    (root / "05_atpg/reports/finish/summaries.rpt").write_text("test coverage 99.94%\n#internal patterns 43\n")
    (root / "05_atpg/logs/atpg_sim.log").write_text("Simulation of 43 patterns completed with 0 mismatches\n")
    (root / "06_pnr/reports/finish/check_routes.rpt").write_text(
        "The optimized via conversion rate based on total routed via count = 93.34%\n"
        "Total number of open nets = 0\nTotal number of DRCs = 0\nTotal number of antenna violations = 0\n"
    )
    (root / "07_extraction/reports/extraction_summary.rpt").write_text(
        "Extracted Nets: 791\nCoupling Caps (Cc): 100 (SS) / 100 (FF)\nResistors (R): 100 (SS) / 100 (FF)\n"
        "Shorts / Opens: 0 / 0 (SS), 0 / 0 (FF)\nStatus: PASS\n"
    )
    (root / "08_sta/reports/02_check_timing.rpt").write_text("No check_timing issues\n")
    (root / "08_sta/reports/04_signoff_mcmm_summary.rpt").write_text(
        "Combined Checks Covered / Violated : 3520 / 0 timing viol, 0 DRC viol across 3868 total checks\nOverall Status : PASS\n"
    )
    for fn, slk in [("04_setup_ss.rpt", "43.35"), ("04_hold_ss.rpt", "0.49"), ("04_setup_ff.rpt", "44.77"), ("04_hold_ff.rpt", "0.07")]:
        (root / "08_sta/reports" / fn).write_text("  slack (MET) {}\n".format(slk))
    (root / "09_physical_verification/reports/drc_summary.rpt").write_text(
        "ICV Rules Executed: 45 (not executed: 0)\nTotal DRCs: 0\nDRC Status: PASS\n"
    )
    (root / "09_physical_verification/reports/lvs_summary.rpt").write_text(
        "Standard Cells: 3005\nMatched Devices: 10876\nMatched Nets: 4974\nMatched Ports: 69\nLVS/PG Status: PASS\n"
    )
    for p in ("gls_ss_compile.log", "gls_ff_compile.log", "gls_scan_compile.log"):
        (root / "10_gls/logs" / p).write_text("Total errors: 0\n")
    for p in ("gls_sim.log", "gls_ff_sim.log"):
        (root / "10_gls/logs" / p).write_text("Total checks : 19\nTotal errors : 0\nRESULT: PASS\n")
    (root / "10_gls/logs/gls_scan_atpg.log").write_text("test coverage 99.94%\n")
    (root / "10_gls/logs/gls_scan_sim.log").write_text("Simulation of 52 patterns completed with 0 mismatches\n")
    for lec_mode in ("rtl_vs_synth", "rtl_vs_dft", "rtl_vs_pnr"):
        (root / "10b_equivalence/logs/fm_{}.log".format(lec_mode)).write_text(
            "Verification SUCCEEDED\n 192 Passing compare points\nFailing (not equivalent)       0       0       0       0       0       0       0       0\n"
        )
        (root / "10b_equivalence/reports/{}_summary.rpt".format(lec_mode)).write_text(
            "Formality Equivalence Check: {}\nStatus: SUCCEEDED\n".format(lec_mode)
        )
    for deliv in (
        "12_outputs/asic_synth.v",
        "12_outputs/asic_scan.v",
        "12_outputs/asic_patterns.stil",
        "12_outputs/asic.v",
        "12_outputs/asic.sdc",
        "12_outputs/asic.spef",
        "12_outputs/asic.gds",
        "08_sta/outputs/asic_ss.sdf",
        "08_sta/outputs/asic_ff.sdf",
    ):
        (root / deliv).write_text("stub\n")
    (root / "12_outputs/asic.def").write_text("SCANCHAINS 1 ;\n")


def test_digital_summary_hardening():
    mod = load_module("digital_summary", DIGITAL_DIR / "11_generate_final_summary.py")

    # 1. Empty dir MUST fail (no MISSING stage can look like PASS)
    with tempfile.TemporaryDirectory() as tmp:
        txt, fails = mod.generate_summary(tmp)
        assert fails, "Empty digital directory must report critical failures"
        assert "Final Signoff Verdict:        FAIL" in txt

    # 2. Full fixture passes cleanly
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        _create_passing_digital_fixture(root)
        txt, fails = mod.generate_summary(str(root))
        assert not fails, "Expected synthetic passing fixture to pass, got: {}".format(fails)
        assert "Final Signoff Verdict:        PASS" in txt

    # 3. Corrupted/empty lint_summary.rpt with existing vc_static.log MUST FAIL (regression test for fallback bug)
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        _create_passing_digital_fixture(root)
        (root / "02_lint_cdc/reports/lint_summary.rpt").write_text("")
        txt, fails = mod.generate_summary(str(root))
        assert fails and any("lint" in f.lower() for f in fails), "Empty lint_summary.rpt must fail"
        assert "Final Signoff Verdict:        FAIL" in txt

    # 4. py_exec missing -> BLOCKED and FAIL
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        _create_passing_digital_fixture(root)
        (root / "02_lint_cdc/logs/vc_static.log").write_text(
            "py_exec: No such file or directory\nDomains: 1\ncheck_cdc command resulted in 0 Error\n"
        )
        txt, fails = mod.generate_summary(str(root))
        assert any("py_exec" in f for f in fails)
        assert "Final Signoff Verdict:        FAIL" in txt

    # 5. Missing ATPG sim verification log MUST FAIL (regression test for silent PASS bug)
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        _create_passing_digital_fixture(root)
        (root / "05_atpg/logs/atpg_sim.log").unlink()
        txt, fails = mod.generate_summary(str(root))
        assert any("ATPG" in f for f in fails), "Missing ATPG serial sim log must fail"
        assert "Final Signoff Verdict:        FAIL" in txt

    # 6. Missing or failing Formality LEC MUST FAIL
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        _create_passing_digital_fixture(root)
        (root / "10b_equivalence/logs/fm_rtl_vs_pnr.log").write_text("Verification FAILED\n")
        txt, fails = mod.generate_summary(str(root))
        assert any("Formality" in f for f in fails), "Failed Formality LEC must fail summary"
        assert "Final Signoff Verdict:        FAIL" in txt


def test_analog_summary_hardening():
    mod = load_module("analog_summary", ANALOG_DIR / "06_reports" / "06_parse_hspice_reports.py")

    with tempfile.TemporaryDirectory() as tmp:
        txt, fails = mod.generate_analog_summary(tmp)
        assert fails, "Empty analog directory must fail"
        assert "Overall Analog SPICE Status: FAIL" in txt

    # Synthetic fixture with a failed .measure entry
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        for sub, base, ext, hdr, row in [
            ("01_opamp_ac/work", "opamp_ac", "ma0", "dc_gain_db gbw_hz phase_margin supply_current_a", "86.0 3.0e7 65.0 2.8e-5"),
            ("02_opamp_temp_sweep/work", "opamp_temp_sweep", "ma0", "temper dc_gain_db gbw_hz phase_margin", "25 86.0 3.0e7 65.0"),
            ("03_opamp_pvt/work", "opamp_pvt", "ma0", "temper dc_gain_db gbw_hz phase_margin supply_current_a", "25 86.0 3.0e7 65.0 2.8e-5"),
            ("03_opamp_pvt/work", "opamp_pvt", "ma1", "temper dc_gain_db gbw_hz phase_margin supply_current_a", "125 82.0 2.5e7 60.0 2.1e-5"),
            ("03_opamp_pvt/work", "opamp_pvt", "ma2", "temper dc_gain_db gbw_hz phase_margin supply_current_a", "-40 90.0 3.8e7 69.0 3.8e-5"),
            ("04_afe_pressure/work", "afe_pressure", "mt0", "vout_p2_mid gain_p2_mid adc_p2_mid vout_p1_mid gain_p1_mid adc_p1_mid vout_p2_max", "1.6 2.0 1986 2.4 2.0 2979 2.9"),
            ("05_afe_temperature_mux/work", "afe_sensor_conditioning", "mt0", "vout_u2_m0 adc_u2_m0 vout_u1_m0 adc_u1_m0 vout_u2_m1 adc_u2_m1 vout_u1_m1 adc_u1_m1 u1_settle_time", "1.6 1985 1.8 2233 2.2 2729 0.02 28 failed"),
            ("05b_level_shifter_1v8_3v3/work", "level_shifter_1v8_3v3", "mt0", "l2h_tplh l2h_tphl l2h_voh h2l_tplh h2l_tphl h2l_voh", "3.3e-10 4.9e-10 3.3 1.8e-10 3.1e-10 1.8"),
            ("05b_level_shifter_1v8_3v3/work", "level_shifter_1v8_3v3", "mt1", "l2h_tplh l2h_tphl l2h_voh h2l_tplh h2l_tphl h2l_voh", "5.6e-10 7.8e-10 3.0 4.6e-10 4.7e-10 1.62"),
            ("05b_level_shifter_1v8_3v3/work", "level_shifter_1v8_3v3", "mt2", "l2h_tplh l2h_tphl l2h_voh h2l_tplh h2l_tphl h2l_voh", "2.4e-10 3.4e-10 3.6 6.5e-11 2.5e-10 1.98"),
        ]:
            wdir = root / sub
            wdir.mkdir(parents=True, exist_ok=True)
            (wdir / "{}.lis".format(base)).write_text("          ***** job concluded\n")
            (wdir / "{}.{}".format(base, ext)).write_text("$DATA1\n{}\n{}\n".format(hdr, row))

        txt, fails = mod.generate_analog_summary(str(root))
        assert any("failed" in f.lower() for f in fails), "Failed HSPICE measurement must fail summary"
        assert "Overall Analog SPICE Status: FAIL" in txt


def test_mixed_signal_analysis_hardening():
    analyze_py = MIXED_SIGNAL_DIR / "04_analysis" / "04_analyze_data.py"
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        adc_csv = root / "adc.csv"
        pwm_csv = root / "pwm.csv"
        out_dir = root / "out"
        adc_csv.write_text(
            "sample_index,time_s,pressure_u2_code,pressure_u1_code,temperature_u2_code,temperature_u1_code,packed_hex\n"
            "0,0.0,1000,1000,1000,1000,64646464\n"
            "1,1e-6,1000,1000,1000,1000,64646464\n"
        )
        pwm_csv.write_text("time_s,sample_index,mode,digital_data_hex,sensor_sel_hex,pwm_out\n")
        res = subprocess.run(
            [sys.executable, "-B", str(analyze_py), "--adc", str(adc_csv), "--pwm", str(pwm_csv), "--output", str(out_dir)],
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            universal_newlines=True,
        )
        assert res.returncode != 0, "Empty pwm_output.csv must fail mixed-signal analysis"


def main():
    tests = [
        test_paths_and_symlinks,
        test_pdk_path_parameterization,
        test_pure_digital_uvm_isolation_and_single_rail_truth,
        test_digital_summary_hardening,
        test_analog_summary_hardening,
        test_mixed_signal_analysis_hardening,
    ]
    for fn in tests:
        fn()
        print("[PASS] {}".format(fn.__name__))
    print("All {} repository integrity tests passed.".format(len(tests)))


if __name__ == "__main__":
    main()
