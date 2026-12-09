#!/usr/bin/env python3
# ==============================================================================
# Step 11: Final Multi-Domain Signoff Summary & Deliverables Dashboard
# Dynamically parses actual tool reports and logs across all flow stages.
# Any missing, blocked, or failed required stage or deliverable triggers FAIL.
# Compatible with Python 3.6+.
# ==============================================================================
import argparse
import os
import re
import sys
from datetime import datetime


def read_text(path):
    if os.path.isfile(path):
        with open(path, "r", errors="ignore") as f:
            return f.read()
    return ""


def check_file(path):
    if os.path.isfile(path) and os.path.getsize(path) > 0:
        size = os.path.getsize(path)
        if size > 1024 * 1024:
            return "PRESENT ({:.2f} MB)".format(size / (1024.0 * 1024.0))
        elif size > 1024:
            return "PRESENT ({:.2f} KB)".format(size / 1024.0)
        else:
            return "PRESENT ({} B)".format(size)
    return "MISSING"


def generate_summary(digital_dir):
    digital_dir = os.path.abspath(digital_dir)
    reports_dir = os.path.join(digital_dir, "11_reports")
    outputs_dir = os.path.join(digital_dir, "12_outputs")
    os.makedirs(reports_dir, exist_ok=True)

    critical_failures = []

    # 1a. Directed RTL Simulation (VCS)
    rtl_sim_log = read_text(os.path.join(digital_dir, "01_simulation", "logs", "vcs_sim.log"))
    rtl_sim_status = "MISSING"
    if not rtl_sim_log:
        critical_failures.append("Directed RTL simulation log missing (01_simulation/logs/vcs_sim.log)")
    else:
        m_res = re.search(r"RESULT:\s*(PASS|FAIL)", rtl_sim_log)
        m_chk = re.search(r"Total checks\s*:\s*(\d+)", rtl_sim_log)
        m_err = re.search(r"Total errors\s*:\s*(\d+)", rtl_sim_log)
        if m_res and m_chk and m_err:
            chk_val = int(m_chk.group(1))
            err_val = int(m_err.group(1))
            if m_res.group(1) == "PASS" and chk_val > 0 and err_val == 0:
                rtl_sim_status = "PASS ({}/{} checks passed, 0 errors)".format(chk_val, chk_val)
            else:
                rtl_sim_status = "FAIL ({} checks, {} errors)".format(chk_val, err_val)
                critical_failures.append("RTL Simulation failed: {}".format(rtl_sim_status))
        else:
            rtl_sim_status = "FAIL (incomplete vcs_sim.log)"
            critical_failures.append("RTL Simulation log incomplete or unparseable")

    # 1b. Pure Digital UVM-1.2 Verification & Coverage (VCS + URG)
    uvm_run_log = read_text(os.path.join(digital_dir, "01_simulation", "logs", "uvm_run.log"))
    uvm_def_log = read_text(os.path.join(digital_dir, "01_simulation", "logs", "uvm_default.log"))
    uvm_cov_dash = read_text(os.path.join(digital_dir, "01_simulation", "reports", "coverage_text", "dashboard.txt"))
    uvm_status = "MISSING"
    if not uvm_run_log:
        critical_failures.append("UVM regression log missing (01_simulation/logs/uvm_run.log)")
    else:
        m_err = re.search(r"UVM_ERROR\s*:\s*(\d+)", uvm_run_log)
        m_fatal = re.search(r"UVM_FATAL\s*:\s*(\d+)", uvm_run_log)
        m_fcov = re.search(r"Overall Functional Coverage:\s*([\d\.]+)\s*%", uvm_run_log)
        def_ok = True
        if uvm_def_log:
            m_d_err = re.search(r"UVM_ERROR\s*:\s*(\d+)", uvm_def_log)
            m_d_fat = re.search(r"UVM_FATAL\s*:\s*(\d+)", uvm_def_log)
            if not (m_d_err and m_d_fat and int(m_d_err.group(1)) == 0 and int(m_d_fat.group(1)) == 0):
                def_ok = False
        if m_err and m_fatal:
            err_cnt = int(m_err.group(1))
            fatal_cnt = int(m_fatal.group(1))
            cov_str = ""
            m_code = re.search(r"SCORE\s+LINE\s+COND.*?\n\s*([\d\.]+)", uvm_cov_dash, re.S)
            if m_code and m_fcov:
                cov_str = ", {}% code / {}% functional cov".format(m_code.group(1), m_fcov.group(1))
            elif m_fcov:
                cov_str = ", {}% functional cov".format(m_fcov.group(1))
            if err_cnt == 0 and fatal_cnt == 0 and def_ok and m_fcov:
                uvm_status = "PASS (0 UVM errors/fatals{})".format(cov_str)
            else:
                uvm_status = "FAIL (run_err={}, run_fatal={}, default_ok={})".format(err_cnt, fatal_cnt, def_ok)
                critical_failures.append("UVM Verification failed: {}".format(uvm_status))
        else:
            uvm_status = "FAIL (incomplete uvm_run.log)"
            critical_failures.append("UVM regression log incomplete or unparseable")

    # 1c. Supplemental Behavioral AFE/ADC UVM Check (functional wrapper, non-signoff)
    afe_uvm_log = read_text(os.path.join(digital_dir, "01_simulation", "logs", "uvm_behavioral_afe.log"))
    afe_uvm_status = "NOT RUN (optional supplemental: make -C 01_simulation uvm-afe)"
    if afe_uvm_log:
        m_err = re.search(r"UVM_ERROR\s*:\s*(\d+)", afe_uvm_log)
        m_fat = re.search(r"UVM_FATAL\s*:\s*(\d+)", afe_uvm_log)
        has_pass = ("AFE_MODE0_PASS" in afe_uvm_log) and ("AFE_MODE1_PASS" in afe_uvm_log) and ("AFE_UVM_PASS" in afe_uvm_log)
        if m_err and m_fat and int(m_err.group(1)) == 0 and int(m_fat.group(1)) == 0 and has_pass:
            afe_uvm_status = "PASS (functional model: Mode 0/1 U1/U2 checks passed, 0 UVM errors)"
        else:
            afe_uvm_status = "FAIL (behavioral AFE UVM check failed)"
            critical_failures.append(afe_uvm_status)

    # 2. RTL Lint & CDC (Synopsys VC SpyGlass)
    lint_summary = read_text(os.path.join(digital_dir, "02_lint_cdc", "reports", "lint_summary.rpt"))
    cdc_summary = read_text(os.path.join(digital_dir, "02_lint_cdc", "reports", "cdc_summary.rpt"))
    vc_log = read_text(os.path.join(digital_dir, "02_lint_cdc", "logs", "vc_static.log"))

    lint_status = "MISSING"
    if not lint_summary and not vc_log:
        critical_failures.append("Lint reports/logs missing (02_lint_cdc)")
    elif "py_exec" in vc_log or "RTLCheckerSummary" in lint_summary:
        lint_status = "BLOCKED (VC SpyGlass RTL checker did not execute: py_exec missing)"
        critical_failures.append(lint_status)
    else:
        m_lint = re.search(r"^\s*Total\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)", lint_summary, re.M)
        if m_lint:
            lint_fatals = int(m_lint.group(1))
            lint_errors = int(m_lint.group(2))
            if lint_errors == 0 and lint_fatals == 0:
                lint_status = "PASS (0 lint errors, 0 fatals)"
            elif lint_errors > 0:
                lint_status = "FAIL ({} lint errors, {} fatals)".format(lint_errors, lint_fatals)
                critical_failures.append(lint_status)
            else:
                lint_status = "FAIL ({} lint tool fatals)".format(lint_fatals)
                critical_failures.append(lint_status)
        else:
            lint_status = "FAIL (lint_summary.rpt missing or unparseable)"
            critical_failures.append(lint_status)

    cdc_status = "MISSING"
    if not cdc_summary and not vc_log:
        critical_failures.append("CDC reports/logs missing (02_lint_cdc)")
    else:
        m_cdc = re.search(r"^\s*Total\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)", cdc_summary, re.M)
        m_log = re.search(r"check_cdc command resulted in\s+(\d+)\s+Error", vc_log)
        if m_cdc or m_log:
            if m_cdc:
                cdc_fatals = int(m_cdc.group(1))
                cdc_errors = int(m_cdc.group(2))
            else:
                cdc_fatals = 0
                cdc_errors = int(m_log.group(1))
            m_dom = re.search(r"Domains:\s*(\d+)", vc_log)
            dom_txt = ", single {} clock domain".format(m_dom.group(1)) if m_dom and m_dom.group(1) == "1" else ""
            if cdc_errors == 0 and cdc_fatals == 0:
                cdc_status = "PASS (0 CDC errors{})".format(dom_txt)
            else:
                cdc_status = "FAIL ({} CDC errors, {} fatals)".format(cdc_errors, cdc_fatals)
                critical_failures.append(cdc_status)
        else:
            cdc_status = "FAIL (CDC check did not complete)"
            critical_failures.append(cdc_status)

    # 3. Synthesis Metrics (Design Compiler pre-DFT RTL synthesis baseline)
    synth_status = "MISSING"
    cell_count = "MISSING"
    area_est = "MISSING"
    power_est = "MISSING"
    area_rpt = read_text(os.path.join(digital_dir, "03_synthesis", "reports", "03_area.rpt"))
    power_rpt = read_text(os.path.join(digital_dir, "03_synthesis", "reports", "03_power.rpt"))
    if not area_rpt:
        critical_failures.append("Synthesis area report missing (03_synthesis/reports/03_area.rpt)")
    else:
        m_area = re.search(r"Total cell area:\s*([\d\.]+)", area_rpt)
        m_cells = re.search(r"Number of cells:\s*(\d+)", area_rpt)
        if m_area and m_cells and int(m_cells.group(1)) > 0:
            synth_status = "PASS (pre-DFT baseline)"
            area_est = "{} um^2".format(m_area.group(1))
            cell_count = m_cells.group(1)
        else:
            synth_status = "FAIL (incomplete 03_area.rpt)"
            critical_failures.append("Synthesis area report incomplete or zero cells")

    if power_rpt:
        m_pwr = re.search(r"Total Dynamic Power\s*=\s*([\d\.]+\s*\w+)", power_rpt)
        if m_pwr:
            power_est = m_pwr.group(1)

    # 4. DFT (TestMAX DFT) & ATPG (TestMAX ATPG + VCS)
    dft_status = "MISSING"
    dft_cell_count = "MISSING"
    dft_area_est = "MISSING"
    dft_chains_rpt = read_text(os.path.join(digital_dir, "04_dft", "reports", "05_finish", "scan_chains.rpt"))
    dft_cells_rpt = read_text(os.path.join(digital_dir, "04_dft", "reports", "05_finish", "scan_cells.rpt"))
    dft_area_rpt = read_text(os.path.join(digital_dir, "04_dft", "reports", "05_finish", "area.rpt"))
    if dft_area_rpt:
        m_da = re.search(r"Total cell area:\s*([\d\.]+)", dft_area_rpt)
        m_dc = re.search(r"Number of cells:\s*(\d+)", dft_area_rpt)
        if m_da:
            dft_area_est = "{} um^2".format(m_da.group(1))
        if m_dc:
            dft_cell_count = m_dc.group(1)
    if not dft_chains_rpt:
        critical_failures.append("DFT scan chains report missing (04_dft/reports/05_finish/scan_chains.rpt)")
    else:
        chain_lens = [int(x) for x in re.findall(r"^\s*I\s+\d+\s+(\d+)\s+", dft_chains_rpt, re.M)]
        if chain_lens:
            chain_cnt = len(chain_lens)
            scan_cells = sum(chain_lens)
        else:
            chain_cnt = len(re.findall(r"Scan chain\s+'", dft_chains_rpt))
            scan_cells = len(re.findall(r"^\s*(?:I\s+\d+\s+)?\d+\s+\S+", dft_cells_rpt, re.M))
        if chain_cnt > 0 and scan_cells > 0:
            dft_status = "PASS ({} scan chain(s), {} scan cells)".format(chain_cnt, scan_cells)
        else:
            dft_status = "FAIL (0 scan chains or 0 scan cells)"
            critical_failures.append("DFT scan insertion produced 0 chains/cells")

    atpg_status = "MISSING"
    atpg_sum_rpt = read_text(os.path.join(digital_dir, "05_atpg", "reports", "finish", "summaries.rpt"))
    atpg_sim_log = read_text(os.path.join(digital_dir, "05_atpg", "logs", "atpg_sim.log"))
    if not atpg_sim_log:
        atpg_sim_log = read_text(os.path.join(digital_dir, "05_atpg", "reports", "finish", "atpg_sim.rpt"))
    if not atpg_sum_rpt:
        critical_failures.append("ATPG summary report missing (05_atpg/reports/finish/summaries.rpt)")
    else:
        m_cov = re.search(r"test coverage\s+([\d\.]+)%", atpg_sum_rpt, re.I)
        m_pat = re.search(r"#(?:internal\s+)?patterns\s+(\d+)", atpg_sum_rpt, re.I)
        cov_txt = m_cov.group(1) + "%" if m_cov else "N/A"
        pat_txt = m_pat.group(1) if m_pat else "0"
        m_sim = re.search(r"completed with (\d+) mismatches", atpg_sim_log)
        if m_cov and m_pat and int(pat_txt) > 0 and m_sim and int(m_sim.group(1)) == 0:
            atpg_status = "PASS ({} STIL patterns, {} cov, 0 sim mismatches)".format(pat_txt, cov_txt)
        elif m_sim and int(m_sim.group(1)) != 0:
            atpg_status = "FAIL ({} sim mismatches)".format(m_sim.group(1))
            critical_failures.append("ATPG serial sim mismatches: {}".format(m_sim.group(1)))
        elif not atpg_sim_log or not m_sim:
            atpg_status = "FAIL (ATPG serial verification log missing or incomplete)"
            critical_failures.append("ATPG serial simulation verification missing/incomplete")
        else:
            atpg_status = "FAIL (incomplete ATPG summary)"
            critical_failures.append("ATPG summary missing pattern count or coverage")

    # 5. Physical PnR (ICC2) & PrimeTime Signoff STA (Multi-Corner OCV + SI)
    pnr_status = "MISSING"
    chk_routes = read_text(os.path.join(digital_dir, "06_pnr", "reports", "finish", "check_routes.rpt"))
    if not chk_routes:
        critical_failures.append("PnR check_routes report missing (06_pnr/reports/finish/check_routes.rpt)")
    else:
        m_r_drc = re.search(r"Total number of DRCs\s*=\s*(\d+)", chk_routes)
        m_r_opn = re.search(r"Total number of open nets\s*=\s*(\d+)", chk_routes)
        m_r_ant = re.search(r"Total number of antenna violations\s*=\s*(\d+)", chk_routes)
        m_via = re.search(r"optimized via conversion rate.*=\s*([\d\.]+%)", chk_routes)
        r_drc = int(m_r_drc.group(1)) if m_r_drc else -1
        r_opn = int(m_r_opn.group(1)) if m_r_opn else -1
        r_ant = int(m_r_ant.group(1)) if m_r_ant else -1
        if r_drc == 0 and r_opn == 0 and r_ant == 0:
            via_txt = ", {} double-via".format(m_via.group(1)) if m_via else ""
            pnr_status = "PASS (0 route DRCs, 0 opens, 0 antennas{})".format(via_txt)
        else:
            pnr_status = "FAIL (DRCs={}, opens={}, ant={})".format(r_drc, r_opn, r_ant)
            critical_failures.append("ICC2 PnR check_routes failed: {}".format(pnr_status))

    pt_check = read_text(os.path.join(digital_dir, "08_sta", "reports", "02_check_timing.rpt"))
    pt_unclocked = "MISSING"
    pt_unconstrained = "MISSING"
    if not pt_check:
        critical_failures.append("STA check_timing report missing (08_sta/reports/02_check_timing.rpt)")
    else:
        pt_unclocked = "0"
        pt_unconstrained = "0"
        m_unclk = re.search(r"(\d+)\s+register clock pins with no clock", pt_check)
        if m_unclk:
            pt_unclocked = m_unclk.group(1)
            if int(pt_unclocked) > 0:
                critical_failures.append("STA: {} unclocked registers".format(pt_unclocked))
        m_unconst = re.search(r"(\d+)\s+endpoints which are not constrained", pt_check)
        if m_unconst:
            pt_unconstrained = m_unconst.group(1)
            if int(pt_unconstrained) > 0:
                critical_failures.append("STA: {} unconstrained endpoints".format(pt_unconstrained))

    mcmm_rpt = read_text(os.path.join(digital_dir, "08_sta", "reports", "04_signoff_mcmm_summary.rpt"))
    pt_violated = "MISSING"
    if not mcmm_rpt:
        critical_failures.append("STA MCMM summary missing (08_sta/reports/04_signoff_mcmm_summary.rpt)")
    else:
        m_comb = re.search(r"Combined Checks Covered / Violated\s*:\s*\d+\s*/\s*(\d+)\s*timing viol,\s*(\d+)\s*DRC viol", mcmm_rpt)
        m_ov = re.search(r"Overall Status\s*:\s*(PASS|FAIL)", mcmm_rpt)
        if m_comb and m_ov:
            pt_violated = "{} timing / {} DRC".format(m_comb.group(1), m_comb.group(2))
            if int(m_comb.group(1)) > 0 or int(m_comb.group(2)) > 0 or m_ov.group(1) != "PASS":
                critical_failures.append("STA MCMM violations/failure: {} ({})".format(pt_violated, m_ov.group(1)))
        else:
            pt_violated = "FAIL (unparseable MCMM summary)"
            critical_failures.append("STA MCMM summary unparseable")

    def parse_pt_slack(rpt_name, label):
        txt = read_text(os.path.join(digital_dir, "08_sta", "reports", rpt_name))
        if not txt:
            critical_failures.append("STA {} report missing".format(label))
            return "MISSING"
        if "No paths with slack less than 0.00" in txt:
            return "MET (slack >= 0.00 ns)"
        m_slack = re.search(r"slack\s+\((?:MET|VIOLATED)\)\s*([-\d\.]+)", txt)
        if m_slack:
            val = float(m_slack.group(1))
            if val < 0.0:
                critical_failures.append("STA {} violation: {} ns".format(label, val))
                return "VIOLATED ({} ns)".format(val)
            return "MET ({} ns)".format(val)
        critical_failures.append("STA {} slack unparseable".format(label))
        return "UNKNOWN"

    pt_ss_setup = parse_pt_slack("04_setup_ss.rpt", "SS Setup")
    pt_ss_hold  = parse_pt_slack("04_hold_ss.rpt", "SS Hold")
    pt_ff_setup = parse_pt_slack("04_setup_ff.rpt", "FF Setup")
    pt_ff_hold  = parse_pt_slack("04_hold_ff.rpt", "FF Hold")

    # 6. Parasitic Extraction (StarRC StarXtract)
    ext_status = "MISSING"
    ext_rpt = read_text(os.path.join(digital_dir, "07_extraction", "reports", "extraction_summary.rpt"))
    if not ext_rpt:
        critical_failures.append("Parasitic extraction report missing (07_extraction/reports/extraction_summary.rpt)")
    else:
        m_nets = re.search(r"Extracted Nets:\s*(\d+)", ext_rpt)
        m_cc   = re.search(r"Coupling Caps \(Cc\):\s*(\d+\s*\(SS\)\s*/\s*\d+\s*\(FF\))", ext_rpt)
        m_res  = re.search(r"Resistors \(R\):\s*(\d+\s*\(SS\)\s*/\s*\d+\s*\(FF\))", ext_rpt)
        m_st   = re.search(r"Status:\s*(PASS|FAIL)", ext_rpt)
        m_so   = re.search(r"Shorts / Opens:\s*0 / 0 \(SS\), 0 / 0 \(FF\)", ext_rpt)
        if m_st and m_st.group(1) == "PASS" and m_nets and int(m_nets.group(1)) > 0 and m_so:
            detail = ", {} Cc, {} R".format(m_cc.group(1), m_res.group(1)) if (m_cc and m_res) else ""
            ext_status = "PASS (StarXtract 3D: {} nets{})".format(m_nets.group(1), detail)
        else:
            ext_status = "FAIL"
            critical_failures.append("Parasitic extraction failed or incomplete")

    # 7. Physical DRC & Transistor LVS (Synopsys ICV)
    drc_status = "MISSING"
    drc_rpt = read_text(os.path.join(digital_dir, "09_physical_verification", "reports", "drc_summary.rpt"))
    if not drc_rpt:
        critical_failures.append("Physical DRC summary missing (09_physical_verification/reports/drc_summary.rpt)")
    else:
        m_st = re.search(r"DRC Status:\s*(PASS|FAIL)", drc_rpt)
        m_tot = re.search(r"Total DRCs:\s*(\d+)", drc_rpt)
        m_rul = re.search(r"ICV Rules Executed:\s*(\d+)", drc_rpt)
        if m_st and m_st.group(1) == "PASS" and m_tot and int(m_tot.group(1)) == 0 and m_rul and int(m_rul.group(1)) > 0:
            drc_status = "PASS (ICV: {} rules, 0 DRCs)".format(m_rul.group(1))
        else:
            drc_status = "FAIL"
            critical_failures.append("Physical DRC failed or had unexecuted rules")

    lvs_status = "MISSING"
    lvs_devs_total = "MISSING"
    lvs_rpt = read_text(os.path.join(digital_dir, "09_physical_verification", "reports", "lvs_summary.rpt"))
    if not lvs_rpt:
        critical_failures.append("Physical LVS summary missing (09_physical_verification/reports/lvs_summary.rpt)")
    else:
        m_st = re.search(r"LVS/PG Status:\s*(PASS|FAIL)", lvs_rpt)
        m_dev = re.search(r"Matched Devices:\s*(\d+)", lvs_rpt)
        m_net = re.search(r"Matched Nets:\s*(\d+)", lvs_rpt)
        m_prt = re.search(r"Matched Ports:\s*(\d+)", lvs_rpt)
        m_std = re.search(r"Standard Cells:\s*(\d+)", lvs_rpt)
        if m_std:
            lvs_devs_total = "{} stdcells / {} transistors".format(m_std.group(1), m_dev.group(1) if m_dev else "?")
        if m_st and m_st.group(1) == "PASS" and m_dev and int(m_dev.group(1)) > 0 and m_net and m_prt:
            lvs_status = "PASS (ICV: {} devs, {} nets, {} ports matched)".format(
                m_dev.group(1), m_net.group(1), m_prt.group(1)
            )
        else:
            lvs_status = "FAIL"
            critical_failures.append("Physical LVS/PG verification failed")

    # 8. Gate-Level Simulation (SS Max SDF, FF Min SDF, Post-PnR Scan ATPG)
    def parse_func_gls(log_path, compile_path, corner_lbl):
        log_txt = read_text(log_path)
        cmp_txt = read_text(compile_path)
        if not log_txt:
            critical_failures.append("GLS {} log missing".format(corner_lbl))
            return "MISSING"
        m_res = re.search(r"RESULT:\s*(PASS|FAIL)", log_txt)
        m_chk = re.search(r"Total checks\s*:\s*(\d+)", log_txt)
        m_err = re.search(r"Total errors\s*:\s*(\d+)", log_txt)
        has_tviol = bool(re.search(r"Timing violation|SDF Error", log_txt, re.I))
        sdf_ok = "Total errors: 0" in cmp_txt
        chk_num = int(m_chk.group(1)) if m_chk else 0
        if m_res and m_res.group(1) == "PASS" and m_err and int(m_err.group(1)) == 0 and chk_num > 0 and not has_tviol and sdf_ok:
            return "PASS ({}/{} checks, 0 errors, 0 SDF/timing viol)".format(chk_num, chk_num)
        critical_failures.append("GLS {} failed".format(corner_lbl))
        return "FAIL (tviol={}, sdf_ok={})".format(has_tviol, sdf_ok)

    gls_ss_status = parse_func_gls(
        os.path.join(digital_dir, "10_gls", "logs", "gls_sim.log"),
        os.path.join(digital_dir, "10_gls", "logs", "gls_ss_compile.log"),
        "SS Max SDF",
    )
    gls_ff_status = parse_func_gls(
        os.path.join(digital_dir, "10_gls", "logs", "gls_ff_sim.log"),
        os.path.join(digital_dir, "10_gls", "logs", "gls_ff_compile.log"),
        "FF Min SDF",
    )

    gls_scan_status = "MISSING"
    scan_sim_log = read_text(os.path.join(digital_dir, "10_gls", "logs", "gls_scan_sim.log"))
    scan_cmp_log = read_text(os.path.join(digital_dir, "10_gls", "logs", "gls_scan_compile.log"))
    scan_atpg_log = read_text(os.path.join(digital_dir, "10_gls", "logs", "gls_scan_atpg.log"))
    if scan_sim_log:
        m_pat_mis = re.search(r"Simulation of (\d+) patterns completed with (\d+) mismatches", scan_sim_log)
        m_cov_post = re.search(r"test coverage\s+([\d\.]+)%", scan_atpg_log, re.I)
        has_tviol = bool(re.search(r"Timing violation|SDF Error", scan_sim_log, re.I))
        sdf_ok = "Total errors: 0" in scan_cmp_log
        if m_pat_mis and int(m_pat_mis.group(1)) > 0 and int(m_pat_mis.group(2)) == 0 and not has_tviol and sdf_ok:
            cov_p = m_cov_post.group(1) + "%" if m_cov_post else "?"
            gls_scan_status = "PASS ({} patterns, {} cov, 0 mismatches, 0 SDF/timing viol)".format(
                m_pat_mis.group(1), cov_p
            )
        else:
            critical_failures.append("Post-PnR Scan GLS failed")
            gls_scan_status = "FAIL"
    else:
        critical_failures.append("Post-PnR Scan GLS log missing")

    # 8b. Formality Logical Equivalence Checking (RTL vs Synth, DFT Scan, Post-PnR)
    def parse_lec(mode_lbl, mode_key):
        log_txt = read_text(os.path.join(digital_dir, "10b_equivalence", "logs", "fm_{}.log".format(mode_key)))
        rpt_txt = read_text(os.path.join(digital_dir, "10b_equivalence", "reports", "{}_summary.rpt".format(mode_key)))
        if not log_txt and not rpt_txt:
            critical_failures.append("Formality {} log/report missing".format(mode_lbl))
            return "MISSING"
        m_pass = re.search(r"^\s*(\d+)\s+Passing compare points", log_txt, re.M)
        m_fail = re.search(r"Failing \(not equivalent\).*?\s+(\d+)\s*$", log_txt, re.M)
        if "Verification SUCCEEDED" in log_txt and (not rpt_txt or "Status: SUCCEEDED" in rpt_txt):
            pts = m_pass.group(1) if m_pass else "?"
            fail_cnt = m_fail.group(1) if m_fail else "0"
            if fail_cnt == "0":
                return "PASS ({} compare points, 0 failing)".format(pts)
        critical_failures.append("Formality {} failed".format(mode_lbl))
        return "FAIL"

    lec_synth_status = parse_lec("RTL vs Synth", "rtl_vs_synth")
    lec_dft_status = parse_lec("RTL vs DFT", "rtl_vs_dft")
    lec_pnr_status = parse_lec("RTL vs PnR", "rtl_vs_pnr")

    # 9. Deliverables (ALL consolidated outputs required for PASS)
    gds_status = check_file(os.path.join(outputs_dir, "asic.gds"))
    def_path = os.path.join(outputs_dir, "asic.def")
    def_status = check_file(def_path)
    def_txt = read_text(def_path)
    scandef_status = check_file(os.path.join(outputs_dir, "asic.scandef"))
    if scandef_status == "MISSING" and "SCANCHAINS" in def_txt:
        scandef_status = "EMBEDDED in asic.def (SCANCHAINS)"
    spef_status = check_file(os.path.join(outputs_dir, "asic.spef"))
    synth_v_status = check_file(os.path.join(outputs_dir, "asic_synth.v"))
    routed_v_status = check_file(os.path.join(outputs_dir, "asic.v"))
    sdc_status = check_file(os.path.join(outputs_dir, "asic.sdc"))
    scan_v_status = check_file(os.path.join(outputs_dir, "asic_scan.v"))
    stil_status = check_file(os.path.join(outputs_dir, "asic_patterns.stil"))

    sdf_ss_path = os.path.join(outputs_dir, "08_sta", "asic_ss.sdf")
    if not os.path.isfile(sdf_ss_path):
        sdf_ss_path = os.path.join(digital_dir, "08_sta", "outputs", "asic_ss.sdf")
    sdf_ff_path = os.path.join(outputs_dir, "08_sta", "asic_ff.sdf")
    if not os.path.isfile(sdf_ff_path):
        sdf_ff_path = os.path.join(digital_dir, "08_sta", "outputs", "asic_ff.sdf")
    sdf_ss_status = check_file(sdf_ss_path)
    sdf_ff_status = check_file(sdf_ff_path)

    for req_name, req_st in [
        ("asic_synth.v", synth_v_status),
        ("asic_scan.v", scan_v_status),
        ("asic_patterns.stil", stil_status),
        ("asic.gds", gds_status),
        ("asic.def", def_status),
        ("asic.scandef", scandef_status),
        ("asic.spef", spef_status),
        ("asic.v", routed_v_status),
        ("asic.sdc", sdc_status),
        ("asic_ss.sdf", sdf_ss_status),
        ("asic_ff.sdf", sdf_ff_status),
    ]:
        if req_st == "MISSING":
            critical_failures.append("Missing deliverable: {}".format(req_name))

    overall_verdict = "PASS" if len(critical_failures) == 0 else "FAIL"
    now = datetime.now().strftime("%Y-%m-%d %H:%M:%S")

    report_lines = [
        "========================================================================",
        "         THESIS 16 - DIGITAL ASIC CORE SIGNOFF FLOW SUMMARY",
        "========================================================================",
        "Project path: {}".format(digital_dir),
        "Date/time:    {}".format(now),
        "Technology:   SCL 180nm CMOS (tsl18fs120 1.8V single-rail, 4M1L)",
        "Design:       asic (69-pin digital core macro; 04_dft asic_scan -> PnR)",
        "",
        "Digital Stage Verification Summary:",
        "  01a. Directed RTL Sim (VCS):     {}".format(rtl_sim_status),
        "  01b. UVM-1.2 & Coverage (VCS):   {}".format(uvm_status),
        "  02.  Lint & CDC (VC SpyGlass):   {}".format(cdc_status if lint_status.startswith("PASS") else lint_status),
        "       Lint Status:                {}".format(lint_status),
        "       CDC Status:                 {}".format(cdc_status),
        "  03.  Logic Synthesis (DC):       {}".format(synth_status),
        "  04.  DFT Scan (TestMAX):         {}".format(dft_status),
        "  05.  ATPG Patterns (TestMAX):    {}".format(atpg_status),
        "  06.  Physical PnR (ICC2):        {}".format(pnr_status),
        "  07.  Parasitic Extraction:       {}".format(ext_status),
        "  08a. STA SS (1.62V/125C OCV+SI): Setup {} | Hold {}".format(pt_ss_setup, pt_ss_hold),
        "  08b. STA FF (1.98V/-40C OCV+SI): Setup {} | Hold {}".format(pt_ff_setup, pt_ff_hold),
        "  09a. Physical DRC (ICV):         {}".format(drc_status),
        "  09b. Physical LVS (ICV):         {}".format(lvs_status),
        "  10a. GLS SS Max SDF (VCS):       {}".format(gls_ss_status),
        "  10b. GLS FF Min SDF (VCS):       {}".format(gls_ff_status),
        "  10c. GLS Post-PnR Scan (VCS+SDF):{}".format(gls_scan_status),
        "  10d. LEC RTL vs Synth (FM):      {}".format(lec_synth_status),
        "  10e. LEC RTL vs DFT (FM):        {}".format(lec_dft_status),
        "  10f. LEC RTL vs PnR (FM):        {}".format(lec_pnr_status),
        "",
        "Supplemental Functional Co-Simulation (Non-Signoff):",
        "  01c. Behavioral AFE UVM (VCS):   {}".format(afe_uvm_status),
        "",
        "------------------------------------------------------------------------",
        "Key Metrics & Timing Health:",
        "------------------------------------------------------------------------",
        "SS Setup / Hold WNS:          {} / {}".format(pt_ss_setup, pt_ss_hold),
        "FF Setup / Hold WNS:          {} / {}".format(pt_ff_setup, pt_ff_hold),
        "Unclocked Registers:          {}".format(pt_unclocked),
        "Unconstrained Endpoints:      {}".format(pt_unconstrained),
        "STA Violated Checks:          {}".format(pt_violated),
        "Pre-DFT Synth Area / Cells:   {} / {} cells".format(area_est, cell_count),
        "Post-DFT Area / Cells (to PnR): {} / {} cells".format(dft_area_est, dft_cell_count),
        "Post-PnR LVS Size (incl fill):{}".format(lvs_devs_total),
        "Pre-DFT Synth Power Estimate: {}".format(power_est),
        "",
        "------------------------------------------------------------------------",
        "Signoff Deliverables (digital/12_outputs & 08_sta/outputs):",
        "------------------------------------------------------------------------",
        "Synthesis Netlist (asic_synth.v): {}".format(synth_v_status),
        "Scan Netlist (asic_scan.v):       {}".format(scan_v_status),
        "ATPG Patterns (asic_patterns.stil):{}".format(stil_status),
        "Routed Gate Netlist (asic.v):     {}".format(routed_v_status),
        "Post-PnR ScanDEF (asic.scandef):  {}".format(scandef_status),
        "Signoff SDC (asic.sdc):           {}".format(sdc_status),
        "Physical Routed DEF (asic.def):   {}".format(def_status),
        "Signoff GDSII (asic.gds):         {}".format(gds_status),
        "Extracted SPEF (asic.spef):       {}".format(spef_status),
        "Signoff SDF SS / FF:              {} / {}".format(sdf_ss_status, sdf_ff_status),
        "",
        "Signoff Scope & Environment Notes:",
        "  - Digital block verified as a 69-pin core macro (no external IO pad ring/ESD/bondpads).",
        "  - Physical PnR implements scan-inserted 04_dft/outputs/asic_scan.v (not asic_synth.v).",
        "  - Single-rail 1.8V VDD/VSS implementation: UPF (00_config/asic.upf) is architectural",
        "    intent only and is NOT loaded by synthesis/DFT/PnR/STA (tsl18fs120 has 0 MV cells).",
        "  - Analog AFE macro receives no scan, no ATPG, no digital PnR, and no ICV LVS.",
        "  - VC SpyGlass RTL lint is blocked when py_exec is missing; CDC is reported separately.",
        "========================================================================",
        "Final Signoff Verdict:        {}".format(overall_verdict),
        "========================================================================",
    ]

    if critical_failures:
        report_lines.append("\nCritical Failures Blocking Signoff:")
        for item in critical_failures:
            report_lines.append("  [X] {}".format(item))
        report_lines.append("========================================================================\n")

    summary_text = "\n".join(report_lines) + "\n"
    out_path = os.path.join(reports_dir, "final_summary.rpt")
    with open(out_path, "w") as f:
        f.write(summary_text)

    return summary_text, critical_failures


def main():
    parser = argparse.ArgumentParser(description="Generate Thesis 16 digital signoff summary.")
    parser.add_argument(
        "--digital-dir",
        default=os.path.dirname(os.path.abspath(__file__)),
        help="Path to the digital flow root directory.",
    )
    args = parser.parse_args()
    summary_text, critical_failures = generate_summary(args.digital_dir)
    print(summary_text)
    if critical_failures:
        sys.exit(1)


if __name__ == "__main__":
    main()
