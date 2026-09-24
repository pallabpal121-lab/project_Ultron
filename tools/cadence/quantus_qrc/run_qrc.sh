#!/usr/bin/env bash
# ==============================================================================
# Script: run_qrc.sh
# Purpose: Execute Cadence Quantus QRC Parasitic Extraction
# Usage: ./run_qrc.sh <gds_file> <top_cell>
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$SCRIPT_DIR/../../source_eda.sh" ]; then
    source "$SCRIPT_DIR/../../source_eda.sh" >/dev/null
fi

TOP_CELL="${1:-asic_256}"
OUT_DIR="$SCRIPT_DIR/qrc_run"
mkdir -p "$OUT_DIR"

echo "=========================================================================="
echo " Running Cadence Quantus QRC 21.2"
echo " Top Cell: $TOP_CELL"
echo "=========================================================================="

qrc -cmd "$SCRIPT_DIR/qrc.cmd"
