#!/usr/bin/env bash
# ==============================================================================
# Step 05: Design-for-Test Scan Chain Insertion (Synopsys TestMAX DFT)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "/home/user17/project_Ultron/source_eda.sh" ]; then
    source "/home/user17/project_Ultron/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 05] DFT SCAN CHAIN INSERTION (Synopsys TestMAX DFT)"
echo "========================================================================"
echo "Tool:        Synopsys TestMAX DFT (dc_shell -64bit insert_dft)"
echo "Inputs:      syn/outputs/asic_256_synth.v, sta/constraints/asic_256.sdc"
echo "Outputs:     dft/outputs/{asic_256_scan.v, asic_256_scan.spf, asic_256_scan.scandef}"
echo "Reports:     dft/reports/{pre_drc,insert_dft,finish}"
echo "------------------------------------------------------------------------"

mkdir -p "$SCRIPT_DIR/outputs/05_dft" "$SCRIPT_DIR/reports/05_dft"

echo "[INFO] Running TestMAX DFT scan insertion pipeline..."
cd "$SCRIPT_DIR/dft"
make dft

# Synchronize deliverables to outputs/ and outputs/05_dft/
echo "[INFO] Synchronizing DFT deliverables and reports..."
cp -f "$SCRIPT_DIR/dft/outputs/"* "$SCRIPT_DIR/outputs/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/dft/outputs/"* "$SCRIPT_DIR/outputs/05_dft/" 2>/dev/null || true
cp -rf "$SCRIPT_DIR/dft/reports/"* "$SCRIPT_DIR/reports/05_dft/" 2>/dev/null || true

echo "------------------------------------------------------------------------"
echo " [STATUS] STEP 05 COMPLETE: TestMAX DFT finished successfully."
echo " Scan Netlist: $SCRIPT_DIR/outputs/05_dft/asic_256_scan.v"
echo " STIL Protocol:$SCRIPT_DIR/outputs/05_dft/asic_256_scan.spf"
echo " ScanDEF:      $SCRIPT_DIR/outputs/05_dft/asic_256_scan.scandef"
echo "========================================================================"
