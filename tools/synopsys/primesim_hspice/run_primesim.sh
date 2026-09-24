#!/usr/bin/env bash
# ==============================================================================
# Script: run_primesim.sh
# Purpose: Execute Synopsys PrimeSim Analog Simulation
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$SCRIPT_DIR/../../source_eda.sh" ]; then
    source "$SCRIPT_DIR/../../source_eda.sh" >/dev/null
fi

INPUT_SPICE="${1:-sample_circuit.sp}"
mkdir -p work logs

echo "=========================================================================="
echo " Running Synopsys PrimeSim (W-2024.09-2 64-bit)"
echo " Input Deck: $INPUT_SPICE"
echo "=========================================================================="

primesim "$INPUT_SPICE"
