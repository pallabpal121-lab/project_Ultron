#!/usr/bin/env bash
# ==============================================================================
# Step 09: Physical Verification Signoff (DRC & PG/LVS Continuity)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v tclsh >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 09] PHYSICAL VERIFICATION (DRC & PG/LVS SIGNOFF)"
echo "========================================================================"

mkdir -p "$SCRIPT_DIR/11_reports/09_physical_verification"

cd "$SCRIPT_DIR/09_physical_verification"
make icv

cp -f "$SCRIPT_DIR/09_physical_verification/reports/"* "$SCRIPT_DIR/11_reports/09_physical_verification/"

echo " [STATUS] STEP 09 COMPLETE: Physical verification PASSED."
echo "========================================================================"
