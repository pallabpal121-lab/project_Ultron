#!/usr/bin/env bash
# ==============================================================================
# Step 07: Place & Route, Layout & GDSII Streaming (Synopsys IC Compiler II)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "/home/user17/project_Ultron/source_eda.sh" ]; then
    source "/home/user17/project_Ultron/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 07] PLACE & ROUTE (Synopsys IC Compiler II)"
echo "========================================================================"
echo "Tool:        Synopsys IC Compiler II (icc2_shell)"
echo "Stages:      01_init -> 02_place -> 03_cts -> 04_route -> 05_finish"
echo "Inputs:      dft/outputs/asic_256_scan.v, dft/outputs/asic_256_scan.scandef"
echo "Outputs:     pnr/outputs/{asic_256.gds, asic_256.def, asic_256.v, asic_256.sdc, asic_256.spef}"
echo "Reports:     pnr/reports/{init,place,cts,route,finish}"
echo "------------------------------------------------------------------------"

mkdir -p "$SCRIPT_DIR/outputs/07_pnr" "$SCRIPT_DIR/reports/07_pnr"
mkdir -p "$SCRIPT_DIR/outputs" "$SCRIPT_DIR/reports"

echo "[INFO] Running IC Compiler II PnR pipeline..."
cd "$SCRIPT_DIR/pnr"
make pnr

# Synchronize deliverables to outputs/ and outputs/07_pnr/
echo "[INFO] Synchronizing PnR deliverables (GDS, DEF, Verilog, SDC, SPEF)..."
cp -f "$SCRIPT_DIR/pnr/outputs/"* "$SCRIPT_DIR/outputs/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/pnr/outputs/"* "$SCRIPT_DIR/outputs/07_pnr/" 2>/dev/null || true
cp -rf "$SCRIPT_DIR/pnr/reports/"* "$SCRIPT_DIR/reports/07_pnr/" 2>/dev/null || true

echo "------------------------------------------------------------------------"
echo " [STATUS] STEP 07 COMPLETE: IC Compiler II PnR finished successfully."
echo " Signoff GDS:  $SCRIPT_DIR/outputs/07_pnr/asic_256.gds"
echo " Routed DEF:   $SCRIPT_DIR/outputs/07_pnr/asic_256.def"
echo " Routed Netlist: $SCRIPT_DIR/outputs/07_pnr/asic_256.v"
echo " Route DRC Rep: $SCRIPT_DIR/reports/07_pnr/finish/check_routes.rpt"
echo "========================================================================"
