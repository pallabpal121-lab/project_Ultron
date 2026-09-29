#!/usr/bin/env bash
# ==============================================================================
# Step 08: Parasitic RC Extraction (Synopsys StarRC / ICC2)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "/home/user17/project_Ultron/source_eda.sh" ]; then
    source "/home/user17/project_Ultron/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 08] PARASITIC EXTRACTION (Synopsys StarRC)"
echo "========================================================================"
echo "Tool:        Synopsys StarRC (starrc_shell / StarXtract)"
echo "Inputs:      pnr/outputs/asic_256.def, pnr/outputs/asic_256.gds"
echo "Outputs:     starrc/outputs/asic_256.spef"
echo "Reports:     starrc/reports/extraction_summary.rpt"
echo "------------------------------------------------------------------------"

mkdir -p "$SCRIPT_DIR/outputs/08_extraction" "$SCRIPT_DIR/reports/08_extraction"
mkdir -p "$SCRIPT_DIR/outputs" "$SCRIPT_DIR/reports"

echo "[INFO] Running StarRC parasitic extraction..."
cd "$SCRIPT_DIR/starrc"
make starrc

# Synchronize deliverables to outputs/ and outputs/08_extraction/
echo "[INFO] Synchronizing parasitic SPEF deliverables and reports..."
cp -f "$SCRIPT_DIR/starrc/outputs/"* "$SCRIPT_DIR/outputs/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/starrc/outputs/"* "$SCRIPT_DIR/outputs/08_extraction/" 2>/dev/null || true
cp -rf "$SCRIPT_DIR/starrc/reports/"* "$SCRIPT_DIR/reports/08_extraction/" 2>/dev/null || true

echo "------------------------------------------------------------------------"
echo " [STATUS] STEP 08 COMPLETE: Parasitic Extraction finished successfully."
echo " SPEF Parasitics: $SCRIPT_DIR/outputs/08_extraction/asic_256.spef"
echo " Summary Report:  $SCRIPT_DIR/reports/08_extraction/extraction_summary.rpt"
echo "========================================================================"
