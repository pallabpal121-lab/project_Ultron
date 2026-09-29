#!/usr/bin/env bash
# ==============================================================================
# Step 06: Test Pattern Generation & Fault Grading (Synopsys TestMAX ATPG)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "/home/user17/project_Ultron/source_eda.sh" ]; then
    source "/home/user17/project_Ultron/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 06] TEST PATTERN GENERATION (Synopsys TestMAX ATPG)"
echo "========================================================================"
echo "Tool:        Synopsys TestMAX ATPG (tmax)"
echo "Inputs:      dft/outputs/asic_256_scan.v, dft/outputs/asic_256_scan.spf"
echo "Outputs:     atpg/outputs/asic_256_patterns.stil, asic_256.faults"
echo "Reports:     atpg/reports/{drc,atpg,faults}.rpt"
echo "------------------------------------------------------------------------"

mkdir -p "$SCRIPT_DIR/outputs/06_atpg" "$SCRIPT_DIR/reports/06_atpg"

echo "[INFO] Running TestMAX ATPG pattern generation..."
cd "$SCRIPT_DIR/atpg"
make atpg

# Synchronize deliverables to outputs/ and outputs/06_atpg/
echo "[INFO] Synchronizing ATPG deliverables and reports..."
cp -f "$SCRIPT_DIR/atpg/outputs/"* "$SCRIPT_DIR/outputs/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/atpg/outputs/"* "$SCRIPT_DIR/outputs/06_atpg/" 2>/dev/null || true
cp -rf "$SCRIPT_DIR/atpg/reports/"* "$SCRIPT_DIR/reports/06_atpg/" 2>/dev/null || true

echo "------------------------------------------------------------------------"
echo " [STATUS] STEP 06 COMPLETE: TestMAX ATPG finished successfully."
echo " STIL Patterns:$SCRIPT_DIR/outputs/06_atpg/asic_256_patterns.stil"
echo " Faults File:  $SCRIPT_DIR/outputs/06_atpg/asic_256.faults"
echo "========================================================================"
