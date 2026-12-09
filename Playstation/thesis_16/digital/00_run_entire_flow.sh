#!/usr/bin/env bash
# ==============================================================================
# Master Orchestrator: End-to-End RTL-to-GDSII ASIC Flow (Thesis 16)
# Runs Steps 00 through 11 sequentially with timing and status checks.
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v dc_shell >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi

FLOW_START=$(date +%s)

echo "========================================================================"
echo "      THESIS 16: RTL-TO-GDSII COMPLETE DIGITAL ASIC FLOW"
echo "      Design:     asic (16-Sensor Reconfigurable Tactile Interface)"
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
    echo ">>> [STAGE $step_num COMPLETED] in $((t_end - t_start))s"
    echo ""
}

run_step "00" "Preflight Environment & Library Validation" "00_preflight_check.sh"
run_step "01" "RTL & UVM Verification (Synopsys VCS)"      "01_run_rtl_simulation.sh"
if [ "${CONTINUE_ON_LINT_BLOCKED:-0}" = "1" ]; then
    if ! run_step "02" "RTL Lint & CDC (Synopsys VC SpyGlass)" "02_run_lint_cdc.sh"; then
        echo ">>> [STAGE 02 BLOCKED/FAILED] Continuing downstream stages (CONTINUE_ON_LINT_BLOCKED=1); Stage 11 will still FAIL signoff." >&2
        echo ""
    fi
else
    run_step "02" "RTL Lint & CDC (Synopsys VC SpyGlass)"  "02_run_lint_cdc.sh"
fi
run_step "03" "Logic Synthesis (Synopsys Design Compiler)" "03_run_logic_synthesis.sh"
run_step "04" "DFT Scan Insertion (Synopsys TestMAX DFT)"  "04_run_dft_scan_insertion.sh"
run_step "05" "ATPG Pattern Gen (Synopsys TestMAX ATPG)"   "05_run_atpg_pattern_gen.sh"
run_step "06" "Place & Route & GDSII (Synopsys ICC2)"      "06_run_pnr_place_and_route.sh"
run_step "07" "Parasitic RC Extraction (SPEF)"             "07_run_parasitic_extraction.sh"
run_step "08" "Signoff STA with SPEF (Synopsys PrimeTime)" "08_run_timing_analysis_sta.sh"
run_step "09" "Physical DRC & PG/LVS Verification"         "09_run_physical_verification.sh"
run_step "10" "Post-Layout Gate-Level Sim (Synopsys VCS)"  "10_run_gate_level_simulation.sh"
run_step "10b" "Logical Equivalence Check (Synopsys Formality)" "10b_run_equivalence.sh"
run_step "11" "Final Signoff Summary Dashboard"            "11_generate_final_summary.sh"

FLOW_END=$(date +%s)
TOTAL_TIME=$((FLOW_END - FLOW_START))

echo "========================================================================"
echo " [SUCCESS] COMPLETE RTL-TO-GDSII FLOW FINISHED IN $((TOTAL_TIME / 60))m $((TOTAL_TIME % 60))s"
echo " Signoff GDSII:      $SCRIPT_DIR/12_outputs/asic.gds"
echo " Routed DEF:         $SCRIPT_DIR/12_outputs/asic.def"
echo " Post-Route Netlist: $SCRIPT_DIR/12_outputs/asic.v"
echo " Signoff SPEF:       $SCRIPT_DIR/12_outputs/asic.spef"
echo " Signoff Summary:    $SCRIPT_DIR/11_reports/final_summary.rpt"
echo "========================================================================"
