#!/usr/bin/env bash
# ==============================================================================
# Step 02: RTL Lint & CDC Analysis (Synopsys VC SpyGlass)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v vc_static_shell >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 02] RTL LINT & CDC VERIFICATION (Synopsys VC SpyGlass)"
echo "========================================================================"

mkdir -p "$SCRIPT_DIR/11_reports/02_lint_cdc"

cd "$SCRIPT_DIR/02_lint_cdc"
make all

cp -f "$SCRIPT_DIR/02_lint_cdc/reports/"* "$SCRIPT_DIR/11_reports/02_lint_cdc/"

echo " [STATUS] STEP 02 COMPLETE: VC SpyGlass Lint & CDC finished."
echo "========================================================================"
