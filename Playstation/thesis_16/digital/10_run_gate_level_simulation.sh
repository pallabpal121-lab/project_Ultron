#!/usr/bin/env bash
# ==============================================================================
# Step 10: Post-Layout Gate-Level Simulation (Synopsys VCS GLS)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v vcs >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 10] POST-LAYOUT GATE-LEVEL SIMULATION (Synopsys VCS)"
echo "========================================================================"

mkdir -p "$SCRIPT_DIR/11_reports/10_gls"

cd "$SCRIPT_DIR/10_gls"
make gls

cp -f "$SCRIPT_DIR/10_gls/reports/"* "$SCRIPT_DIR/11_reports/10_gls/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/10_gls/logs/gls_sim.log" "$SCRIPT_DIR/11_reports/10_gls/"
cp -f "$SCRIPT_DIR/10_gls/logs/gls_ff_sim.log" "$SCRIPT_DIR/11_reports/10_gls/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/10_gls/logs/gls_scan_sim.log" "$SCRIPT_DIR/11_reports/10_gls/" 2>/dev/null || true

echo " [STATUS] STEP 10 COMPLETE: Post-Layout GLS PASSED."
echo "========================================================================"
