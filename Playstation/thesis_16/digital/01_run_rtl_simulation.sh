#!/usr/bin/env bash
# ==============================================================================
# Step 01: Directed RTL & UVM-1.2 Functional Verification (Synopsys VCS)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v vcs >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 01] RTL & UVM VERIFICATION (Synopsys VCS)"
echo "========================================================================"

mkdir -p "$SCRIPT_DIR/11_reports/01_simulation"

cd "$SCRIPT_DIR/01_simulation"
make sim
make uvm

cp -rf "$SCRIPT_DIR/01_simulation/reports/"* "$SCRIPT_DIR/11_reports/01_simulation/"
cp -f "$SCRIPT_DIR/01_simulation/logs/vcs_sim.log" "$SCRIPT_DIR/11_reports/01_simulation/"
cp -f "$SCRIPT_DIR/01_simulation/logs/uvm_run.log" "$SCRIPT_DIR/11_reports/01_simulation/"
cp -f "$SCRIPT_DIR/01_simulation/logs/uvm_default.log" "$SCRIPT_DIR/11_reports/01_simulation/" 2>/dev/null || true

echo " [STATUS] STEP 01 COMPLETE: Directed RTL + UVM Simulation PASSED."
echo "========================================================================"
