#!/usr/bin/env bash
# ==============================================================================
# Step 04: DFT Scan Chain Insertion (Synopsys TestMAX DFT)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v dc_shell >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 04] DFT SCAN CHAIN INSERTION (Synopsys TestMAX DFT)"
echo "========================================================================"

mkdir -p "$SCRIPT_DIR/12_outputs/04_dft" "$SCRIPT_DIR/11_reports/04_dft"

cd "$SCRIPT_DIR/04_dft"
make dft

cp -f "$SCRIPT_DIR/04_dft/outputs/"* "$SCRIPT_DIR/12_outputs/"
cp -f "$SCRIPT_DIR/04_dft/outputs/"* "$SCRIPT_DIR/12_outputs/04_dft/"
cp -rf "$SCRIPT_DIR/04_dft/reports/"* "$SCRIPT_DIR/11_reports/04_dft/"

echo " [STATUS] STEP 04 COMPLETE: TestMAX DFT scan insertion finished."
echo "========================================================================"
