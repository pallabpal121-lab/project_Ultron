#!/usr/bin/env bash
# ==============================================================================
# Step 11: Collect Deliverables & Generate Final Signoff Summary Dashboard
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "========================================================================"
echo " [STEP 11] GENERATE FINAL SIGNOFF SUMMARY DASHBOARD"
echo "========================================================================"

python3 -B "$SCRIPT_DIR/11_generate_final_summary.py"
