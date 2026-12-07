#!/usr/bin/env bash
# ==============================================================================
# Step 07: Parasitic RC Extraction & SPEF Validation
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v starrc_shell >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 07] PARASITIC RC EXTRACTION (SPEF)"
echo "========================================================================"

mkdir -p "$SCRIPT_DIR/12_outputs/07_extraction" "$SCRIPT_DIR/11_reports/07_extraction"

cd "$SCRIPT_DIR/07_extraction"
make starrc

cp -f "$SCRIPT_DIR/07_extraction/outputs/"* "$SCRIPT_DIR/12_outputs/"
cp -f "$SCRIPT_DIR/07_extraction/outputs/"* "$SCRIPT_DIR/12_outputs/07_extraction/"
cp -f "$SCRIPT_DIR/07_extraction/reports/"* "$SCRIPT_DIR/11_reports/07_extraction/"

echo " [STATUS] STEP 07 COMPLETE: Parasitic extraction finished."
echo "========================================================================"
