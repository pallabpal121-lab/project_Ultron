#!/usr/bin/env bash
# ==============================================================================
# Step 05: ATPG Test Pattern Generation (Synopsys TestMAX ATPG)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v tmax >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 05] ATPG PATTERN GENERATION (Synopsys TestMAX ATPG)"
echo "========================================================================"

mkdir -p "$SCRIPT_DIR/12_outputs/05_atpg" "$SCRIPT_DIR/11_reports/05_atpg"

cd "$SCRIPT_DIR/05_atpg"
make atpg

cp -f "$SCRIPT_DIR/05_atpg/outputs/"* "$SCRIPT_DIR/12_outputs/"
cp -f "$SCRIPT_DIR/05_atpg/outputs/"* "$SCRIPT_DIR/12_outputs/05_atpg/"
cp -rf "$SCRIPT_DIR/05_atpg/reports/"* "$SCRIPT_DIR/11_reports/05_atpg/"

echo " [STATUS] STEP 05 COMPLETE: TestMAX ATPG finished."
echo "========================================================================"
