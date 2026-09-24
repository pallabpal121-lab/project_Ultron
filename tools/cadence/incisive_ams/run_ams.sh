#!/usr/bin/env bash
# ==============================================================================
# Script: run_ams.sh
# Purpose: Execute Cadence Incisive AMS Designer Simulation
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$SCRIPT_DIR/../../source_eda.sh" ]; then
    source "$SCRIPT_DIR/../../source_eda.sh" >/dev/null
fi

TOP_MODULE="${1:-tb_top}"
shift || true
EXTRA_FILES="$@"

mkdir -p work logs

echo "=========================================================================="
echo " Running Cadence Incisive AMS Designer (irun 64-bit)"
echo " Top Module: $TOP_MODULE"
echo "=========================================================================="

irun -64bit -ams \
    -cdslib cds_ams.lib \
    -hdlvar hdl.var \
    -access +rwc \
    -log logs/irun_ams.log \
    -top "$TOP_MODULE" \
    $EXTRA_FILES
