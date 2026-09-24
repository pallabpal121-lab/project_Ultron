#!/usr/bin/env bash
# ==============================================================================
# Script: run_spectre.sh
# Purpose: Execute Cadence Spectre simulation with 64-bit precision
# Usage: ./run_spectre.sh <input_file.scs> [options]
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$SCRIPT_DIR/../../source_eda.sh" ]; then
    source "$SCRIPT_DIR/../../source_eda.sh" >/dev/null
fi

INPUT_NETLIST="${1:-sample_afe_tb.scs}"
OUT_DIR="$SCRIPT_DIR/output"
mkdir -p "$OUT_DIR"

echo "=========================================================================="
echo " Running Cadence Spectre 21.1 (64-bit)"
echo " Input Netlist: $INPUT_NETLIST"
echo " Output Dir:    $OUT_DIR"
echo "=========================================================================="

spectre -64 \
    +escchars \
    +log "$OUT_DIR/spectre.log" \
    -raw "$OUT_DIR/psf" \
    "$INPUT_NETLIST"

echo "Spectre simulation completed. Log: $OUT_DIR/spectre.log"
