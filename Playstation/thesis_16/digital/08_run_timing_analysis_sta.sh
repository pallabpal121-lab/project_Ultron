#!/usr/bin/env bash
# ==============================================================================
# Step 08: Signoff Static Timing Analysis with SPEF (Synopsys PrimeTime)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v pt_shell >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 08] SIGNOFF STATIC TIMING ANALYSIS (Synopsys PrimeTime)"
echo "========================================================================"

mkdir -p "$SCRIPT_DIR/12_outputs/08_sta" "$SCRIPT_DIR/11_reports/08_sta"

cd "$SCRIPT_DIR/08_sta"
make sta STA_MODE=signoff

cp -f "$SCRIPT_DIR/08_sta/outputs/"* "$SCRIPT_DIR/12_outputs/08_sta/"
cp -f "$SCRIPT_DIR/08_sta/reports/"* "$SCRIPT_DIR/11_reports/08_sta/"

echo " [STATUS] STEP 08 COMPLETE: PrimeTime Signoff STA finished."
echo "========================================================================"
