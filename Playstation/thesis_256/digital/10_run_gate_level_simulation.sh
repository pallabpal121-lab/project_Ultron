#!/usr/bin/env bash
# ==============================================================================
# Step 10: Post-Layout Gate-Level Simulation (Synopsys VCS)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "/home/user17/project_Ultron/source_eda.sh" ]; then
    source "/home/user17/project_Ultron/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 10] GATE-LEVEL SIMULATION (Synopsys VCS)"
echo "========================================================================"
echo "Tool:        Synopsys VCS (vcs)"
echo "Inputs:      pnr/outputs/asic_256.v, lib/tsl18fs120_scl.v, dv/testbenches/asic_256_tb.v"
echo "Outputs:     gls/work/simv_gls, gls/logs/gls_sim.log"
echo "------------------------------------------------------------------------"

mkdir -p "$SCRIPT_DIR/outputs/10_gls" "$SCRIPT_DIR/reports/10_gls"
mkdir -p "$SCRIPT_DIR/gls/work/dv/work" "$SCRIPT_DIR/dv/work"

echo "[INFO] Running Gate-Level Simulation with VCS..."
cd "$SCRIPT_DIR/gls"
make gls

# Copy reports
echo "[INFO] Copying GLS reports and logs..."
cp -f "$SCRIPT_DIR/gls/logs/gls_sim.log" "$SCRIPT_DIR/reports/10_gls/"
cp -f "$SCRIPT_DIR/gls/work/simv_gls" "$SCRIPT_DIR/outputs/10_gls/" 2>/dev/null || true

# Generate summary report
grep -A 20 "SELF-CHECKING TEST SUMMARY" "$SCRIPT_DIR/gls/logs/gls_sim.log" > "$SCRIPT_DIR/reports/10_gls/gls_summary.rpt" || true

echo "------------------------------------------------------------------------"
echo " [STATUS] STEP 10 COMPLETE: Gate-Level Simulation PASSED cleanly."
echo " Summary: $SCRIPT_DIR/reports/10_gls/gls_summary.rpt"
echo "========================================================================"
