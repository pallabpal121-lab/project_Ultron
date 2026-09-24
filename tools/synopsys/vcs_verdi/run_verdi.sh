#!/usr/bin/env bash
# ==============================================================================
# Script: run_verdi.sh
# Purpose: Launch Synopsys Verdi Interactive Debug GUI
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$SCRIPT_DIR/../../source_eda.sh" ]; then
    source "$SCRIPT_DIR/../../source_eda.sh" >/dev/null
fi

FSDB_FILE="${1:-inter.fsdb}"

echo "=========================================================================="
echo " Launching Synopsys Verdi (W-2024.09-1)"
echo " FSDB: $FSDB_FILE"
echo "=========================================================================="

verdi -dbdir work/simv.daidir -ssf "$FSDB_FILE" &
