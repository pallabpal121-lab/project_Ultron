#!/usr/bin/env bash
# ==============================================================================
# Step 06: Place & Route and GDSII Export (Synopsys IC Compiler II)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v icc2_shell >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 06] PLACE & ROUTE (Synopsys IC Compiler II)"
echo "========================================================================"

mkdir -p "$SCRIPT_DIR/12_outputs/06_pnr" "$SCRIPT_DIR/11_reports/06_pnr"

cd "$SCRIPT_DIR/06_pnr"
make pnr

cp -f "$SCRIPT_DIR/06_pnr/outputs/"* "$SCRIPT_DIR/12_outputs/"
cp -f "$SCRIPT_DIR/06_pnr/outputs/"* "$SCRIPT_DIR/12_outputs/06_pnr/"
cp -rf "$SCRIPT_DIR/06_pnr/reports/"* "$SCRIPT_DIR/11_reports/06_pnr/"

echo " [STATUS] STEP 06 COMPLETE: IC Compiler II Place & Route finished."
echo "========================================================================"
