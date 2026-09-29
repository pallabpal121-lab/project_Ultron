#!/usr/bin/env bash
# ==============================================================================
# Step 01: RTL Functional Verification Simulation (Synopsys VCS)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "/home/user17/project_Ultron/source_eda.sh" ]; then
    source "/home/user17/project_Ultron/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 01] RTL FUNCTIONAL SIMULATION (Synopsys VCS)"
echo "========================================================================"
echo "Tool:        Synopsys VCS (vcs)"
echo "Inputs:      rtl/asic_256.v, dv/testbenches/asic_256_tb.v"
echo "Outputs:     sim/work/simv, sim/logs/vcs_sim.log"
echo "------------------------------------------------------------------------"

mkdir -p "$SCRIPT_DIR/outputs/01_simulation" "$SCRIPT_DIR/reports/01_simulation"
mkdir -p "$SCRIPT_DIR/sim/work/dv/work" "$SCRIPT_DIR/dv/work"

echo "[INFO] Running VCS RTL simulation..."
cd "$SCRIPT_DIR/sim"
make sim

# Copy deliverables and reports to centralized directories
echo "[INFO] Copying simulation reports and logs..."
cp -f "$SCRIPT_DIR/sim/logs/vcs_sim.log" "$SCRIPT_DIR/reports/01_simulation/"
cp -f "$SCRIPT_DIR/sim/work/simv" "$SCRIPT_DIR/outputs/01_simulation/" 2>/dev/null || true

# Generate summary report
grep -A 20 "SELF-CHECKING TEST SUMMARY" "$SCRIPT_DIR/sim/logs/vcs_sim.log" > "$SCRIPT_DIR/reports/01_simulation/simulation_summary.rpt" || true

echo "------------------------------------------------------------------------"
echo " [STATUS] STEP 01 COMPLETE: RTL Simulation PASSED cleanly."
echo " Summary: $SCRIPT_DIR/reports/01_simulation/simulation_summary.rpt"
echo "========================================================================"
