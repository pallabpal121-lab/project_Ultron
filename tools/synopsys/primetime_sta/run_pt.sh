#!/usr/bin/env bash
# ==============================================================================
# Script: run_pt.sh
# Purpose: Execute Synopsys PrimeTime Static Timing Analysis
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$SCRIPT_DIR/../../source_eda.sh" ]; then
    source "$SCRIPT_DIR/../../source_eda.sh" >/dev/null
fi

mkdir -p work logs reports outputs

if [ "$1" == "--gui" ]; then
    echo "Launching PrimeTime GUI..."
    pt_shell -gui &
else
    TCL_SCRIPT="${1:-sta_template.tcl}"
    echo "=========================================================================="
    echo " Running Synopsys PrimeTime (W-2024.09-SP1)"
    echo " Script: $TCL_SCRIPT"
    echo "=========================================================================="
    pt_shell -f "$TCL_SCRIPT" | tee logs/pt_sta.log
fi
