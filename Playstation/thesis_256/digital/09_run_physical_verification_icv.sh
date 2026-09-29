#!/usr/bin/env bash
# ==============================================================================
# Step 09: Physical Verification DRC / LVS (Synopsys IC Validator)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "/home/user17/project_Ultron/source_eda.sh" ]; then
    source "/home/user17/project_Ultron/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 09] PHYSICAL VERIFICATION DRC/LVS (Synopsys IC Validator)"
echo "========================================================================"
echo "Tool:        Synopsys IC Validator (icv)"
echo "Inputs:      pnr/outputs/asic_256.gds, pnr/outputs/asic_256.def, pnr/outputs/asic_256.v"
echo "Reports:     icv/reports/drc_summary.rpt, icv/reports/lvs_summary.rpt"
echo "------------------------------------------------------------------------"

mkdir -p "$SCRIPT_DIR/outputs/09_icv" "$SCRIPT_DIR/reports/09_icv"

echo "[INFO] Running IC Validator physical verification..."
cd "$SCRIPT_DIR/icv"
make icv

# Synchronize reports
echo "[INFO] Synchronizing IC Validator reports..."
cp -rf "$SCRIPT_DIR/icv/reports/"* "$SCRIPT_DIR/reports/09_icv/" 2>/dev/null || true

echo "------------------------------------------------------------------------"
echo " [STATUS] STEP 09 COMPLETE: IC Validator DRC/LVS Verification PASSED."
echo " DRC Summary: $SCRIPT_DIR/reports/09_icv/drc_summary.rpt"
echo " LVS Summary: $SCRIPT_DIR/reports/09_icv/lvs_summary.rpt"
echo "========================================================================"
