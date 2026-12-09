#!/usr/bin/env bash
# ==============================================================================
# Step 10b: Logical Equivalence Checking (Synopsys Formality)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v fm_shell >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 10b] LOGICAL EQUIVALENCE CHECKING (Synopsys Formality)"
echo "========================================================================"

mkdir -p "$SCRIPT_DIR/11_reports/10b_equivalence"

cd "$SCRIPT_DIR/10b_equivalence"
make all

cp -f "$SCRIPT_DIR/10b_equivalence/reports/"* "$SCRIPT_DIR/11_reports/10b_equivalence/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/10b_equivalence/logs/"*.log "$SCRIPT_DIR/11_reports/10b_equivalence/" 2>/dev/null || true

echo " [STATUS] STEP 10b COMPLETE: Formality Equivalence Checking PASSED."
echo "========================================================================"
