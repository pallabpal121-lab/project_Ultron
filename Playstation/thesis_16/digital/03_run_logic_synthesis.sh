#!/usr/bin/env bash
# ==============================================================================
# Step 03: Logic Synthesis (Synopsys Design Compiler)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v dc_shell >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 03] LOGIC SYNTHESIS (Synopsys Design Compiler)"
echo "========================================================================"

mkdir -p "$SCRIPT_DIR/12_outputs/03_synthesis" "$SCRIPT_DIR/11_reports/03_synthesis"

cd "$SCRIPT_DIR/03_synthesis"
make synth

cp -f "$SCRIPT_DIR/03_synthesis/outputs/"* "$SCRIPT_DIR/12_outputs/"
cp -f "$SCRIPT_DIR/03_synthesis/outputs/"* "$SCRIPT_DIR/12_outputs/03_synthesis/"
cp -f "$SCRIPT_DIR/03_synthesis/reports/"* "$SCRIPT_DIR/11_reports/03_synthesis/"

echo " [STATUS] STEP 03 COMPLETE: Design Compiler Synthesis finished."
echo "========================================================================"
