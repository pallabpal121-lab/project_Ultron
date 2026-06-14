#!/usr/bin/env python3
import os
import sys
import re
import glob
import shutil
from datetime import datetime
import subprocess

prefix = ""

def get_current_time():
    return datetime.now().strftime("%Y-%m-%d %H:%M:%S")

def path_with_prefix(path):
    if not prefix:
        return path
    # Handle absolute paths or paths already containing prefix
    if path.startswith(prefix):
        return path
    return os.path.join(prefix, path)

def read_file_safe(path):
    full_path = path_with_prefix(path)
    if not os.path.exists(full_path):
        return ""
    try:
        with open(full_path, "r", errors="ignore") as f:
            return f.read()
    except:
        return ""

def write_file_safe(path, content):
    full_path = path_with_prefix(path)
    try:
        os.makedirs(os.path.dirname(full_path), exist_ok=True)
        with open(full_path, "w") as f:
            f.write(content)
        return True
    except Exception as e:
        print(f"[ERROR] Failed to write to {full_path}: {e}")
        return False

def get_git_commit():
    try:
        res = subprocess.run(["git", "rev-parse", "--short", "HEAD"], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        if res.returncode == 0:
            return res.stdout.strip()
    except:
        pass
    return "UNKNOWN"

def handle_lint():
    log_path = "lint/logs/lint.log"
    report_path = "lint/reports/lint.rpt"
    summary_path = "lint/reports/lint_summary.rpt"
    
    log_content = read_file_safe(log_path)
    if not log_content:
        write_file_safe(summary_path, "MISSING")
        write_file_safe(report_path, "No log file found.")
        return

    # Extract warnings and errors
    lines = log_content.splitlines()
    violations = []
    has_errors = False
    
    for line in lines:
        if re.search(r"warning|error|syntax error|multiple drivers|inferred latch", line, re.IGNORECASE):
            violations.append(line)
            if re.search(r"error|syntax error|multiple drivers|inferred latch", line, re.IGNORECASE):
                has_errors = True

    write_file_safe(report_path, "\n".join(violations) if violations else "No lint warnings or errors found.")
    
    status = "FAIL" if (has_errors or "ERROR" in log_content.upper()) else "PASS"
    write_file_safe(summary_path, status)
    print(f"[SUMMARY] Lint Stage: {status}")

def handle_cdc():
    log_path = "cdc/reports/cdc.rpt"
    summary_path = "cdc/reports/cdc_summary.rpt"
    
    cdc_content = read_file_safe(log_path)
    if not cdc_content:
        write_file_safe(summary_path, "MISSING")
        return

    if "[SUCCESS]" in cdc_content or "violations: 0" in cdc_content:
        status = "PASS"
    elif "[FAIL]" in cdc_content or "violations" in cdc_content:
        status = "FAIL"
    else:
        status = "UNKNOWN"
        
    write_file_safe(summary_path, status)
    print(f"[SUMMARY] CDC Stage: {status}")

def handle_synth():
    log_path = "synth/logs/synth.log"
    area_report = "synth/reports/area.rpt"
    cell_report = "synth/reports/cell_usage.rpt"
    summary_path = "synth/reports/synth_summary.rpt"
    
    # Dynamically detect netlist file in results
    design_name = "asic"
    synth_files = glob.glob(path_with_prefix("synth/results/*_synth.v"))
    if synth_files:
        design_name = os.path.basename(synth_files[0]).replace("_synth.v", "")
    else:
        design_files = glob.glob(path_with_prefix("design/*.v"))
        if design_files:
            design_name = os.path.splitext(os.path.basename(design_files[0]))[0]

    netlist_path = f"synth/results/{design_name}_synth.v"
    
    log_content = read_file_safe(log_path)
    if not log_content:
        write_file_safe(summary_path, "MISSING")
        return

    # Extract Yosys statistics
    stat_block = ""
    hierarchy_match = re.search(r"(=== design hierarchy ===.*?)(?:$|===)", log_content, re.DOTALL | re.IGNORECASE)
    if hierarchy_match:
        stat_block += hierarchy_match.group(1)
        
    cell_match = re.search(r"(=== design cells ===.*?)(?:$|\n[a-zA-Z])", log_content, re.DOTALL | re.IGNORECASE)
    if cell_match:
        stat_block += "\n" + cell_match.group(1)

    # Fallback to general Yosys stats
    if not stat_block:
        fallback_match = re.search(r"(Number of wires:.*)", log_content, re.DOTALL)
        if fallback_match:
            stat_block = fallback_match.group(1)

    write_file_safe(area_report, stat_block if stat_block else "No statistics block found.")
    write_file_safe(cell_report, stat_block if stat_block else "No cell usage block found.")

    # Determine status
    if os.path.exists(path_with_prefix(netlist_path)) and not re.search(r"error:", log_content, re.IGNORECASE):
        status = "PASS"
    else:
        status = "FAIL"
        
    write_file_safe(summary_path, status)
    print(f"[SUMMARY] Synthesis Stage: {status}")

def handle_sta():
    log_path = "sta/logs/sta.log"
    setup_path = "sta/reports/setup.rpt"
    hold_path = "sta/reports/hold.rpt"
    summary_path = "sta/reports/timing_summary.rpt"
    
    log_content = read_file_safe(log_path)
    setup_content = read_file_safe(setup_path)
    hold_content = read_file_safe(hold_path)
    
    wns_max = "UNKNOWN"
    tns_max = "UNKNOWN"
    wns_min = "UNKNOWN"
    tns_min = "UNKNOWN"
    
    # Parse WNS / TNS from log
    wns_max_match = re.findall(r"wns\s+max\s+(-?[\d.]+)", log_content, re.IGNORECASE)
    if wns_max_match:
        wns_max = wns_max_match[-1]
    wns_min_match = re.findall(r"wns\s+min\s+(-?[\d.]+)", log_content, re.IGNORECASE)
    if wns_min_match:
        wns_min = wns_min_match[-1]
        
    tns_max_match = re.findall(r"tns\s+max\s+(-?[\d.]+)", log_content, re.IGNORECASE)
    if tns_max_match:
        tns_max = tns_max_match[-1]
    tns_min_match = re.findall(r"tns\s+min\s+(-?[\d.]+)", log_content, re.IGNORECASE)
    if tns_min_match:
        tns_min = tns_min_match[-1]

    setup_status = "UNKNOWN"
    hold_status = "UNKNOWN"
    
    if setup_content:
        if "VIOLATED" in setup_content:
            setup_status = "FAIL"
        elif "MET" in setup_content:
            setup_status = "PASS"
        else:
            slack_vals = re.findall(r"(-?[\d.]+)\s+slack", setup_content)
            if slack_vals and float(slack_vals[0]) < 0:
                setup_status = "FAIL"
            elif slack_vals:
                setup_status = "PASS"

    if hold_content:
        if "VIOLATED" in hold_content:
            hold_status = "FAIL"
        elif "MET" in hold_content:
            hold_status = "PASS"
        else:
            slack_vals = re.findall(r"(-?[\d.]+)\s+slack", hold_content)
            if slack_vals and float(slack_vals[0]) < 0:
                hold_status = "FAIL"
            elif slack_vals:
                hold_status = "PASS"

    if setup_status == "UNKNOWN" and wns_max != "UNKNOWN":
        setup_status = "PASS" if float(wns_max) >= 0 else "FAIL"
    if hold_status == "UNKNOWN" and wns_min != "UNKNOWN":
        hold_status = "PASS" if float(wns_min) >= 0 else "FAIL"

    summary_content = (
        f"WNS Setup (Max): {wns_max}\n"
        f"TNS Setup (Max): {tns_max}\n"
        f"Setup Timing status: {setup_status}\n"
        f"WNS Hold (Min): {wns_min}\n"
        f"TNS Hold (Min): {tns_min}\n"
        f"Hold Timing status: {hold_status}\n"
    )
    write_file_safe(summary_path, summary_content)
    print(f"[SUMMARY] STA Setup: {setup_status}, Hold: {hold_status}")

def handle_power(vcd=False):
    log_path = "sta/logs/power_vcd_compare.log" if vcd else "sta/logs/power_compare.log"
    report_path = "sta/reports/power_vcd_compare.rpt" if vcd else "sta/reports/power_compare.rpt"
    
    log_content = read_file_safe(log_path)
    if not log_content:
        return
        
    power_blocks = re.findall(r"(====================================================.*?)(?=\n====================================================|$)", log_content, re.DOTALL)
    
    write_file_safe(report_path, "\n".join(power_blocks) if power_blocks else log_content)
    print(f"[SUMMARY] Power report generated: {report_path}")

def handle_layout():
    log_path = "pd/work/layout.log"
    summary_path = "pd/reports/layout_summary.rpt"
    
    runs_dir = path_with_prefix("pd/work/runs")
    runs = sorted(glob.glob(os.path.join(runs_dir, "RUN_*")))
    if not runs:
        write_file_safe(summary_path, "DRC: MISSING\nLVS: MISSING\nAntenna: MISSING\nLayout Flow: MISSING")
        return

    latest_run = runs[-1]
    
    # Read manufacturability.rpt
    manu_rpt_path = os.path.join(latest_run, "76-misc-reportmanufacturability/manufacturability.rpt")
    manu_content = ""
    if os.path.exists(manu_rpt_path):
        try:
            with open(manu_rpt_path, "r") as f:
                manu_content = f.read()
        except:
            pass
    
    drc_status = "UNKNOWN"
    lvs_status = "UNKNOWN"
    antenna_status = "UNKNOWN"
    
    if manu_content:
        ant_match = re.search(r"\*\s*Antenna\s*\n\s*(Passed|Failed|Passed\s*✅|Failed\s*❌)", manu_content, re.IGNORECASE)
        if ant_match:
            antenna_status = "PASS" if "pass" in ant_match.group(1).lower() else "FAIL"
            
        lvs_match = re.search(r"\*\s*LVS\s*\n\s*(Passed|Failed|Passed\s*✅|Failed\s*❌)", manu_content, re.IGNORECASE)
        if lvs_match:
            lvs_status = "PASS" if "pass" in lvs_match.group(1).lower() else "FAIL"
            
        drc_match = re.search(r"\*\s*DRC\s*\n\s*(Passed|Failed|Passed\s*✅|Failed\s*❌)", manu_content, re.IGNORECASE)
        if drc_match:
            drc_status = "PASS" if "pass" in drc_match.group(1).lower() else "FAIL"

    # Copy layout reports
    magic_drc_rpt = os.path.join(latest_run, "64-magic-drc/reports/drc.magic.rpt")
    if os.path.exists(magic_drc_rpt):
        write_file_safe("pd/reports/drc.rpt", read_file_safe(magic_drc_rpt))
    if os.path.exists(manu_rpt_path):
        write_file_safe("pd/reports/antenna.rpt", read_file_safe(manu_rpt_path))

    # Copy deliverables
    gds_files = glob.glob(os.path.join(latest_run, "final/gds/*.gds"))
    if gds_files:
        write_file_safe("pd/results/final.gds", read_file_safe(gds_files[0]))
        
    def_files = glob.glob(os.path.join(latest_run, "final/def/*.def"))
    if def_files:
        write_file_safe("pd/results/final.def", read_file_safe(def_files[0]))
        
    nl_files = glob.glob(os.path.join(latest_run, "final/nl/*.v"))
    if nl_files:
        write_file_safe("pd/results/final.v", read_file_safe(nl_files[0]))
        
    spef_files = glob.glob(os.path.join(latest_run, "final/spef/nom/*.spef"))
    if spef_files:
        write_file_safe("pd/results/final.spef", read_file_safe(spef_files[0]))

    # Overall layout status
    layout_log = read_file_safe(log_path)
    flow_status = "PASS"
    if "error" in layout_log.lower() or not gds_files:
        flow_status = "FAIL"
    if drc_status == "FAIL" or lvs_status == "FAIL" or antenna_status == "FAIL":
        flow_status = "FAIL"
        
    summary_content = (
        f"DRC: {drc_status}\n"
        f"LVS: {lvs_status}\n"
        f"Antenna: {antenna_status}\n"
        f"Layout Flow: {flow_status}\n"
    )
    write_file_safe(summary_path, summary_content)
    print(f"[SUMMARY] Layout Flow: {flow_status} (DRC: {drc_status}, LVS: {lvs_status}, Antenna: {antenna_status})")

def handle_sim(gls=False):
    stage_name = "gls" if gls else "sim"
    log_path = f"dv/logs/{stage_name}.log"
    report_path = f"dv/reports/{stage_name}.rpt"
    
    log_content = read_file_safe(log_path)
    if not log_content:
        write_file_safe(report_path, "MISSING")
        return
        
    summary_match = re.search(r"(===.*?TEST SUMMARY.*===)", log_content, re.DOTALL)
    if summary_match:
        report_content = summary_match.group(1)
    else:
        report_content = log_content

    write_file_safe(report_path, report_content)
    
    status = "FAIL"
    if "RESULT: TEST PASS" in log_content or "Simulation finished successfully" in log_content:
        if "FAIL" not in report_content:
            status = "PASS"
            
    write_file_safe(f"dv/reports/{stage_name}_summary.rpt", status)
    print(f"[SUMMARY] Simulation {stage_name}: {status}")

def handle_final():
    print("[INFO] Generating final flow summary...")
    
    lint_status = read_file_safe("lint/reports/lint_summary.rpt").strip() or "MISSING"
    cdc_status = read_file_safe("cdc/reports/cdc_summary.rpt").strip() or "MISSING"
    synth_status = read_file_safe("synth/reports/synth_summary.rpt").strip() or "MISSING"
    
    sta_summary = read_file_safe("sta/reports/timing_summary.rpt")
    setup_status = "MISSING"
    hold_status = "MISSING"
    wns_max = "MISSING"
    tns_max = "MISSING"
    wns_min = "MISSING"
    tns_min = "MISSING"
    
    if sta_summary:
        setup_match = re.search(r"Setup Timing status:\s+(\w+)", sta_summary)
        if setup_match:
            setup_status = setup_match.group(1)
        hold_match = re.search(r"Hold Timing status:\s+(\w+)", sta_summary)
        if hold_match:
            hold_status = hold_match.group(1)
        wns_max_match = re.search(r"WNS Setup \(Max\):\s+([\d.-]+|UNKNOWN)", sta_summary)
        if wns_max_match:
            wns_max = wns_max_match.group(1)
        tns_max_match = re.search(r"TNS Setup \(Max\):\s+([\d.-]+|UNKNOWN)", sta_summary)
        if tns_max_match:
            tns_max = tns_max_match.group(1)
        wns_min_match = re.search(r"WNS Hold \(Min\):\s+([\d.-]+|UNKNOWN)", sta_summary)
        if wns_min_match:
            wns_min = wns_min_match.group(1)
        tns_min_match = re.search(r"TNS Hold \(Min\):\s+([\d.-]+|UNKNOWN)", sta_summary)
        if tns_min_match:
            tns_min = tns_min_match.group(1)

    power_status = "MISSING"
    if os.path.exists(path_with_prefix("sta/reports/power_compare.rpt")) or os.path.exists(path_with_prefix("sta/reports/power_vcd_compare.rpt")):
        power_status = "AVAILABLE"

    layout_summary = read_file_safe("pd/reports/layout_summary.rpt")
    layout_status = "MISSING"
    drc_status = "MISSING"
    lvs_status = "MISSING"
    antenna_status = "MISSING"
    if layout_summary:
        flow_match = re.search(r"Layout Flow:\s+(\w+)", layout_summary)
        if flow_match:
            layout_status = flow_match.group(1)
        drc_match = re.search(r"DRC:\s+(\w+)", layout_summary)
        if drc_match:
            drc_status = drc_match.group(1)
        lvs_match = re.search(r"LVS:\s+(\w+)", layout_summary)
        if lvs_match:
            lvs_status = lvs_match.group(1)
        ant_match = re.search(r"Antenna:\s+(\w+)", layout_summary)
        if ant_match:
            antenna_status = ant_match.group(1)

    sim_status = read_file_safe("dv/reports/sim_summary.rpt").strip() or "MISSING"
    gls_status = read_file_safe("dv/reports/gls_summary.rpt").strip() or "MISSING"

    # Dynamic Design Name Detection
    design_name = "asic"
    synth_files = glob.glob(path_with_prefix("synth/results/*_synth.v"))
    if synth_files:
        design_name = os.path.basename(synth_files[0]).replace("_synth.v", "")
    else:
        design_files = glob.glob(path_with_prefix("design/*.v"))
        if design_files:
            design_name = os.path.splitext(os.path.basename(design_files[0]))[0]

    cell_count = "MISSING"
    area_metrics = "MISSING"
    synth_stats = read_file_safe("synth/reports/area.rpt")
    if synth_stats:
        cell_match = re.search(r"Number of cells:\s+(\d+)", synth_stats) or re.search(r"(\d+)\s+cells", synth_stats)
        if cell_match:
            cell_count = cell_match.group(1)
        wire_match = re.search(r"Number of wires:\s+(\d+)", synth_stats) or re.search(r"(\d+)\s+wires", synth_stats)
        if wire_match:
            area_metrics = f"{wire_match.group(1)} wires"

    power_val = "MISSING"
    power_compare = read_file_safe("sta/reports/power_compare.rpt")
    if power_compare:
        total_power_match = re.findall(r"Total\s+[\d.e+-]+\s+[\d.e+-]+\s+[\d.e+-]+\s+([\d.e+-]+)", power_compare)
        if total_power_match:
            power_val = f"Static Toggle Power: {total_power_match[0]} W"
    power_vcd = read_file_safe("sta/reports/power_vcd_compare.rpt")
    if power_vcd:
        total_power_match = re.findall(r"Total\s+[\d.e+-]+\s+[\d.e+-]+\s+[\d.e+-]+\s+([\d.e+-]+)", power_vcd)
        if total_power_match:
            power_val = f"VCD Dynamic Power: {total_power_match[0]} W (Worst Mode)"

    cdc_rpt = read_file_safe("cdc/reports/cdc.rpt")
    cdc_violations = "MISSING"
    if cdc_rpt:
        violations_match = re.search(r"Violations:\s+(\d+)", cdc_rpt)
        if violations_match:
            cdc_violations = violations_match.group(1)

    lint_rpt = read_file_safe("lint/reports/lint.rpt")
    lint_count = "0 errors/warnings"
    if lint_rpt and lint_rpt.strip() != "No lint warnings or errors found.":
        lines = lint_rpt.strip().splitlines()
        errors = sum(1 for l in lines if "error" in l.lower())
        warnings = len(lines) - errors
        lint_count = f"{errors} errors, {warnings} warnings"

    synth_netlist = f"synth/results/{design_name}_synth.v" if os.path.exists(path_with_prefix(f"synth/results/{design_name}_synth.v")) else "MISSING"
    cdc_netlist = "cdc/results/cdc_netlist.json" if os.path.exists(path_with_prefix("cdc/results/cdc_netlist.json")) else "MISSING"
    vcd_path = "dv/results/waveform.vcd" if os.path.exists(path_with_prefix("dv/results/waveform.vcd")) else "MISSING"
    gds_path = "pd/results/final.gds" if os.path.exists(path_with_prefix("pd/results/final.gds")) else "MISSING"
    def_path = "pd/results/final.def" if os.path.exists(path_with_prefix("pd/results/final.def")) else "MISSING"
    spef_path = "pd/results/final.spef" if os.path.exists(path_with_prefix("pd/results/final.spef")) else "MISSING"

    # Determine final result
    critical_fails = [cdc_status, synth_status, setup_status, hold_status, layout_status, gls_status, sim_status]
    if any(x == "FAIL" for x in critical_fails):
        final_result = "FAIL"
    elif any(x == "MISSING" for x in critical_fails):
        final_result = "FAIL"
    elif lint_status == "FAIL" or (isinstance(lint_count, str) and ("error" in lint_count.lower() or "warning" in lint_count.lower())):
        final_result = "PASS_WITH_WARNINGS"
    else:
        final_result = "PASS"

    summary = f"""========================================================================
                      {design_name.upper()} FLOW SUMMARY
========================================================================
Project path: {os.getcwd()}
Date/time:    {get_current_time()}
Git commit:   {get_git_commit()}

Early RTL quality:
  Lint:           {lint_status}
  RTL Simulation: {sim_status}
  CDC:            {cdc_status}

Implementation:
  Synthesis:      {synth_status}
  STA setup:      {setup_status}
  STA hold:       {hold_status}
  Power:          {power_status}

Physical/signoff:
  Layout:         {layout_status}
  DRC:            {drc_status}
  Antenna:        {antenna_status}
  GLS:            {gls_status}

------------------------------------------------------------------------
Key Metrics:
------------------------------------------------------------------------
WNS (Setup):                  {wns_max} ns
TNS (Setup):                  {tns_max} ns
WNS (Hold):                   {wns_min} ns
TNS (Hold):                   {tns_min} ns
Setup violations count:       {"0" if setup_status == "PASS" else "Yes"}
Hold violations count:        {"0" if hold_status == "PASS" else "Yes"}
Area estimate:                {area_metrics}
Cell count:                   {cell_count}
Power estimation:             {power_val}
CDC unsafe crossings:         {cdc_violations}
Lint violations:              {lint_count}
DRC status:                   {drc_status}
LVS status:                   {lvs_status}
Antenna status:               {antenna_status}

------------------------------------------------------------------------
Important Generated Outputs:
------------------------------------------------------------------------
Synth netlist:  {synth_netlist}
CDC JSON:       {cdc_netlist}
VCD Waveform:   {vcd_path}
GDS Layout:     {gds_path}
DEF Floorplan:  {def_path}
SPEF Parasitic: {spef_path}
========================================================================
Final result:     {final_result}
========================================================================
"""
    write_file_safe("reports/final_summary.rpt", summary)
    print("\n" + summary)

if __name__ == "__main__":
    # Parse manual prefix argument
    for idx, arg in enumerate(sys.argv):
        if arg.startswith("--prefix="):
            prefix = arg.split("=")[1].strip()
        elif arg == "--prefix" and idx + 1 < len(sys.argv):
            prefix = sys.argv[idx + 1].strip()
            
    # Normalize prefix (strip trailing slash)
    if prefix:
        prefix = prefix.rstrip("/")
        
    stage = ""
    for idx, arg in enumerate(sys.argv):
        if arg.startswith("--stage="):
            stage = arg.split("=")[1].strip()
        elif arg == "--stage" and idx + 1 < len(sys.argv):
            stage = sys.argv[idx + 1].strip()
            
    if not stage:
        print("Usage: generate_summary.py --stage [lint|cdc|synth|sta|power|power-vcd|layout|sim|gls|final] [--prefix prefix]")
        sys.exit(1)
        
    if stage == "lint":
        handle_lint()
    elif stage == "cdc":
        handle_cdc()
    elif stage == "synth":
        handle_synth()
    elif stage == "sta":
        handle_sta()
    elif stage == "power":
        handle_power(vcd=False)
    elif stage == "power-vcd":
        handle_power(vcd=True)
    elif stage == "layout":
        handle_layout()
    elif stage == "sim":
        handle_sim(gls=False)
    elif stage == "gls":
        handle_sim(gls=True)
    elif stage == "final":
        handle_final()
    else:
        print(f"Unknown stage: {stage}")
        sys.exit(1)
