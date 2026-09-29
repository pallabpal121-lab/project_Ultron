#!/usr/bin/env bash
# ==============================================================================
# Step 11: Collect All Deliverables & Generate Final Signoff Dashboard
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "/home/user17/project_Ultron/source_eda.sh" ]; then
    source "/home/user17/project_Ultron/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 11] GENERATE FINAL SIGNOFF SUMMARY DASHBOARD"
echo "========================================================================"

# Make sure all deliverables are synchronized into outputs/ and reports/
mkdir -p "$SCRIPT_DIR/outputs/01_simulation" "$SCRIPT_DIR/reports/01_simulation"
mkdir -p "$SCRIPT_DIR/outputs/02_cdc" "$SCRIPT_DIR/reports/02_cdc_lint"
mkdir -p "$SCRIPT_DIR/outputs/03_synthesis" "$SCRIPT_DIR/reports/03_synthesis"
mkdir -p "$SCRIPT_DIR/outputs/04_sta" "$SCRIPT_DIR/reports/04_sta"
mkdir -p "$SCRIPT_DIR/outputs/05_dft" "$SCRIPT_DIR/reports/05_dft"
mkdir -p "$SCRIPT_DIR/outputs/06_atpg" "$SCRIPT_DIR/reports/06_atpg"
mkdir -p "$SCRIPT_DIR/outputs/07_pnr" "$SCRIPT_DIR/reports/07_pnr"
mkdir -p "$SCRIPT_DIR/outputs/08_extraction" "$SCRIPT_DIR/reports/08_extraction"
mkdir -p "$SCRIPT_DIR/outputs/09_icv" "$SCRIPT_DIR/reports/09_icv"
mkdir -p "$SCRIPT_DIR/outputs/10_gls" "$SCRIPT_DIR/reports/10_gls"

# Synchronize reports into numbered folders
cp -rf "$SCRIPT_DIR/syn/reports/"* "$SCRIPT_DIR/reports/03_synthesis/" 2>/dev/null || true
cp -rf "$SCRIPT_DIR/pt/reports/"* "$SCRIPT_DIR/reports/04_sta/" 2>/dev/null || true
cp -rf "$SCRIPT_DIR/dft/reports/"* "$SCRIPT_DIR/reports/05_dft/" 2>/dev/null || true
cp -rf "$SCRIPT_DIR/atpg/reports/"* "$SCRIPT_DIR/reports/06_atpg/" 2>/dev/null || true
cp -rf "$SCRIPT_DIR/pnr/reports/"* "$SCRIPT_DIR/reports/07_pnr/" 2>/dev/null || true
cp -rf "$SCRIPT_DIR/starrc/reports/"* "$SCRIPT_DIR/reports/08_extraction/" 2>/dev/null || true
cp -rf "$SCRIPT_DIR/icv/reports/"* "$SCRIPT_DIR/reports/09_icv/" 2>/dev/null || true
cp -rf "$SCRIPT_DIR/gls/reports/"* "$SCRIPT_DIR/reports/10_gls/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/gls/logs/gls_sim.log" "$SCRIPT_DIR/reports/10_gls/" 2>/dev/null || true

# Synchronize root outputs
cp -f "$SCRIPT_DIR/syn/outputs/"* "$SCRIPT_DIR/outputs/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/syn/outputs/"* "$SCRIPT_DIR/outputs/03_synthesis/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/pt/outputs/"* "$SCRIPT_DIR/outputs/04_sta/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/dft/outputs/"* "$SCRIPT_DIR/outputs/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/dft/outputs/"* "$SCRIPT_DIR/outputs/05_dft/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/atpg/outputs/"* "$SCRIPT_DIR/outputs/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/atpg/outputs/"* "$SCRIPT_DIR/outputs/06_atpg/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/pnr/outputs/"* "$SCRIPT_DIR/outputs/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/pnr/outputs/"* "$SCRIPT_DIR/outputs/07_pnr/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/gls/work/simv_gls" "$SCRIPT_DIR/outputs/10_gls/" 2>/dev/null || true
cp -f "$SCRIPT_DIR/icv/reports/"* "$SCRIPT_DIR/outputs/09_icv/" 2>/dev/null || true

if [ -f "$SCRIPT_DIR/pnr/outputs/asic_256.spef.default_25.spef" ]; then
    cp -f "$SCRIPT_DIR/pnr/outputs/asic_256.spef.default_25.spef" "$SCRIPT_DIR/outputs/asic_256.spef"
    cp -f "$SCRIPT_DIR/pnr/outputs/asic_256.spef.default_25.spef" "$SCRIPT_DIR/outputs/08_extraction/asic_256.spef"
fi

python3 "$SCRIPT_DIR/11_generate_final_summary.py"

echo "------------------------------------------------------------------------"
echo " Final Summary Report:  $SCRIPT_DIR/reports/final_summary.rpt"
echo " Numbered Summary File: $SCRIPT_DIR/reports/00_final_flow_summary.rpt"
echo "========================================================================"
