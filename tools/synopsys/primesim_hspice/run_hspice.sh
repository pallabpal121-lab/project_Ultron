#!/usr/bin/env bash
# ==============================================================================
# Script: run_hspice.sh
# Purpose: Execute Synopsys HSPICE Simulation
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$SCRIPT_DIR/../../source_eda.sh" ]; then
    source "$SCRIPT_DIR/../../source_eda.sh" >/dev/null
fi

INPUT_SPICE="${1:-sample_circuit.sp}"
OUT_FILE="${INPUT_SPICE%.*}.lis"
mkdir -p work logs

echo "=========================================================================="
echo " Running Synopsys HSPICE (W-2024.09-2 64-bit)"
echo " Input Deck: $INPUT_SPICE"
echo " Listing:    $OUT_FILE"
echo "=========================================================================="

hspice -i "$INPUT_SPICE" -o "$OUT_FILE" -mt 4
