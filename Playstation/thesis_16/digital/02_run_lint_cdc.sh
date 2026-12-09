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
rc=0
make all || rc=$?

cp -f "$SCRIPT_DIR/02_lint_cdc/reports/"* "$SCRIPT_DIR/11_reports/02_lint_cdc/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/02_lint_cdc/logs/vc_static.log" "$SCRIPT_DIR/11_reports/02_lint_cdc/" 2>/dev/null || true

if [ "$rc" -ne 0 ]; then
    echo " [STATUS] STEP 02 BLOCKED/FAILED (exit code $rc). See $SCRIPT_DIR/11_reports/02_lint_cdc/ for details." >&2
    exit "$rc"
fi

echo " [STATUS] STEP 02 COMPLETE: VC SpyGlass Lint & CDC passed."
echo "========================================================================"
