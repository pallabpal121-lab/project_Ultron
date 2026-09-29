#!/usr/bin/env bash
# ==============================================================================
# Step 04: Static Timing Analysis (Synopsys PrimeTime)
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "/home/user17/project_Ultron/source_eda.sh" ]; then
    source "/home/user17/project_Ultron/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 04] STATIC TIMING ANALYSIS (Synopsys PrimeTime)"
echo "========================================================================"
echo "Tool:        Synopsys PrimeTime (pt_shell)"
echo "Inputs:      syn/outputs/asic_256_synth.v, sta/constraints/asic_256.sdc"
echo "Outputs:     pt/outputs/asic_256_annotated.sdc"
echo "Reports:     pt/reports/{setup,hold,qor,constraints}.rpt"
echo "------------------------------------------------------------------------"

mkdir -p "$SCRIPT_DIR/outputs/04_sta" "$SCRIPT_DIR/reports/04_sta"

echo "[INFO] Running PrimeTime STA pipeline..."
cd "$SCRIPT_DIR/pt"
make sta

# Synchronize deliverables to outputs/04_sta and reports/04_sta
echo "[INFO] Synchronizing PrimeTime deliverables and reports..."
cp -f "$SCRIPT_DIR/pt/outputs/"* "$SCRIPT_DIR/outputs/04_sta/" 2>/dev/null || true
cp -rf "$SCRIPT_DIR/pt/reports/"* "$SCRIPT_DIR/reports/04_sta/" 2>/dev/null || true

echo "------------------------------------------------------------------------"
echo " [STATUS] STEP 04 COMPLETE: PrimeTime STA finished successfully."
echo " Setup Timing: $SCRIPT_DIR/reports/04_sta/setup_timing.rpt"
echo " Hold Timing:  $SCRIPT_DIR/reports/04_sta/hold_timing.rpt"
echo "========================================================================"
