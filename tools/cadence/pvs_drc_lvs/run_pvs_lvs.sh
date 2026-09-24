#!/usr/bin/env bash
# ==============================================================================
# Script: run_pvs_lvs.sh
# Purpose: Execute Cadence PVS LVS comparison
# Usage: ./run_pvs_lvs.sh <gds_file> <source_netlist> <top_cell>
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$SCRIPT_DIR/../../source_eda.sh" ]; then
    source "$SCRIPT_DIR/../../source_eda.sh" >/dev/null
fi

GDS_FILE="${1:-asic_256.gds}"
SRC_NETLIST="${2:-asic_256.spi}"
TOP_CELL="${3:-asic_256}"
OUT_DIR="$SCRIPT_DIR/lvs_run"
mkdir -p "$OUT_DIR"

echo "=========================================================================="
echo " Running Cadence PVS LVS"
echo " Top Cell: $TOP_CELL | GDS: $GDS_FILE | Netlist: $SRC_NETLIST"
echo "=========================================================================="

pvs -lvs \
    -control "$SCRIPT_DIR/pvs_lvs.ctl" \
    -ui_data "$OUT_DIR" \
    -log "$OUT_DIR/pvs_lvs.log" \
    -top_cell "$TOP_CELL" \
    -source_top_cell "$TOP_CELL" \
    -source_cdl "$SRC_NETLIST" \
    "$GDS_FILE"
