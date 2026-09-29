#!/usr/bin/env bash
# ==============================================================================
# Step 03: Logic Synthesis & Gate Mapping (Synopsys Design Compiler)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "/home/user17/project_Ultron/source_eda.sh" ]; then
    source "/home/user17/project_Ultron/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 03] LOGIC SYNTHESIS (Synopsys Design Compiler)"
echo "========================================================================"
echo "Tool:        Synopsys Design Compiler (dc_shell -64bit)"
echo "Inputs:      rtl/asic_256.v, sta/constraints/asic_256.sdc"
echo "Outputs:     syn/outputs/asic_256_synth.v, asic_256_synth.sdc, asic_256_synth.ddc"
echo "Reports:     syn/reports/{area,timing,power,qor,check_design}.rpt"
echo "------------------------------------------------------------------------"

mkdir -p "$SCRIPT_DIR/outputs/03_synthesis" "$SCRIPT_DIR/reports/03_synthesis"
mkdir -p "$SCRIPT_DIR/outputs" "$SCRIPT_DIR/reports"

echo "[INFO] Running Design Compiler synthesis pipeline..."
cd "$SCRIPT_DIR/syn"
make synth

# Synchronize deliverables to outputs/ and outputs/03_synthesis/
echo "[INFO] Synchronizing synthesis deliverables and reports..."
cp -f "$SCRIPT_DIR/syn/outputs/"* "$SCRIPT_DIR/outputs/"
cp -f "$SCRIPT_DIR/syn/outputs/"* "$SCRIPT_DIR/outputs/03_synthesis/"
cp -rf "$SCRIPT_DIR/syn/reports/"* "$SCRIPT_DIR/reports/03_synthesis/"

echo "------------------------------------------------------------------------"
echo " [STATUS] STEP 03 COMPLETE: Logic Synthesis finished successfully."
echo " Gate Netlist: $SCRIPT_DIR/outputs/03_synthesis/asic_256_synth.v"
echo " Area Report:  $SCRIPT_DIR/reports/03_synthesis/area.rpt"
echo " Timing Rep:   $SCRIPT_DIR/reports/03_synthesis/timing.rpt"
echo "========================================================================"
