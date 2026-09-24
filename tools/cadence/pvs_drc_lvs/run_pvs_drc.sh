#!/usr/bin/env bash
# ==============================================================================
# Script: run_pvs_drc.sh
# Purpose: Execute Cadence PVS DRC on layout GDS
# Usage: ./run_pvs_drc.sh <gds_file> <top_cell>
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$SCRIPT_DIR/../../source_eda.sh" ]; then
    source "$SCRIPT_DIR/../../source_eda.sh" >/dev/null
fi

GDS_FILE="${1:-asic_256.gds}"
TOP_CELL="${2:-asic_256}"
OUT_DIR="$SCRIPT_DIR/drc_run"
mkdir -p "$OUT_DIR"

echo "=========================================================================="
echo " Running Cadence PVS DRC"
echo " Top Cell: $TOP_CELL | GDS: $GDS_FILE"
echo "=========================================================================="

pvs -drc \
    -control "$SCRIPT_DIR/pvs_drc.ctl" \
    -ui_data "$OUT_DIR" \
    -log "$OUT_DIR/pvs_drc.log" \
    -top_cell "$TOP_CELL" \
    "$GDS_FILE"
