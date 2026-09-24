#!/usr/bin/env bash
# ==============================================================================
# Script: run_dft.sh
# Purpose: Execute Synopsys TestMAX DFT / ATPG Flow
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$SCRIPT_DIR/../../source_eda.sh" ]; then
    source "$SCRIPT_DIR/../../source_eda.sh" >/dev/null
fi

mkdir -p work logs reports outputs

MODE="${1:---dft}"
shift || true
SCRIPT="${1}"

if [ "$MODE" == "--atpg" ]; then
    echo "=========================================================================="
    echo " Running Synopsys TestMAX ATPG (tmax)"
    echo "=========================================================================="
    tmax -64bit -tcl "$SCRIPT" | tee logs/atpg.log
else
    echo "=========================================================================="
    echo " Running Synopsys TestMAX DFT Scan Insertion (dc_shell -dft)"
    echo "=========================================================================="
    dc_shell -64bit -f "$SCRIPT" | tee logs/dft.log
fi
