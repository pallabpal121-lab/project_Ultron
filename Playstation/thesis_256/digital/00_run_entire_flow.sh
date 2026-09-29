#!/usr/bin/env bash
# ==============================================================================
# Master Orchestrator: End-to-End RTL-to-GDSII ASIC Flow Runner
# Runs all tools sequentially one by one with progress monitoring
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "/home/user17/project_Ultron/source_eda.sh" ]; then
    source "/home/user17/project_Ultron/source_eda.sh" > /dev/null 2>&1
fi

FLOW_START=$(date +%s)

echo "========================================================================"
echo "      PROJECT ULTRON: RTL TO GDSII COMPLETE ASIC FLOW"
echo "      Design:     asic_256 (256-sensor reconfigurable tactile interface)"
echo "      Technology: SCL 180nm CMOS (4 Metal, 1 Poly)"
echo "      Start Time: $(date)"
echo "========================================================================"
echo ""

run_step() {
    local step_num="$1"
    local step_name="$2"
    local step_script="$3"

    echo ">>> [STAGE $step_num]: $step_name ..."
    local t_start=$(date +%s)
    bash "$SCRIPT_DIR/$step_script"
    local t_end=$(date +%s)
    local t_dur=$((t_end - t_start))
    echo ">>> [STAGE $step_num COMPLETED] in ${t_dur}s"
    echo ""
}

# Run each tool step one by one
run_step "00" "Preflight Environment & Library Validation" "00_preflight_check.sh"
run_step "01" "RTL Functional Simulation (Synopsys VCS)"    "01_run_rtl_simulation.sh"
run_step "02" "Clock Domain Crossing & Lint Checks"         "02_run_cdc_check.sh"
run_step "03" "Logic Synthesis (Synopsys Design Compiler)"   "03_run_logic_synthesis.sh"
run_step "04" "Static Timing Analysis (Synopsys PrimeTime)"  "04_run_timing_analysis_sta.sh"
run_step "05" "DFT Scan Insertion (Synopsys TestMAX DFT)"   "05_run_dft_scan_insertion.sh"
run_step "06" "ATPG Pattern Gen (Synopsys TestMAX ATPG)"    "06_run_atpg_pattern_gen.sh"
run_step "07" "Place & Route & GDSII (Synopsys ICC2)"       "07_run_pnr_place_and_route.sh"
run_step "08" "Parasitic Extraction (Synopsys StarRC)"      "08_run_parasitic_extraction_starrc.sh"
run_step "09" "Physical Verification (Synopsys ICV)"        "09_run_physical_verification_icv.sh"
run_step "10" "Gate-Level Simulation (Synopsys VCS GLS)"    "10_run_gate_level_simulation.sh"
run_step "11" "Final Signoff Summary Dashboard"             "11_generate_final_summary.sh"

FLOW_END=$(date +%s)
TOTAL_TIME=$((FLOW_END - FLOW_START))
MINS=$((TOTAL_TIME / 60))
SECS=$((TOTAL_TIME % 60))

echo "========================================================================"
echo " [SUCCESS] ENTIRE RTL-TO-GDS FLOW COMPLETED IN ${MINS}m ${SECS}s!"
echo " Signoff GDSII Layout: $SCRIPT_DIR/outputs/asic_256.gds"
echo " Routed DEF Floorplan: $SCRIPT_DIR/outputs/asic_256.def"
echo " Post-Route Netlist:   $SCRIPT_DIR/outputs/asic_256.v"
echo " Signoff SPEF:         $SCRIPT_DIR/outputs/asic_256.spef"
echo " Master Signoff Rep:   $SCRIPT_DIR/reports/final_summary.rpt"
echo "========================================================================"
