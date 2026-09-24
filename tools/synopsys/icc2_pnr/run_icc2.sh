#!/usr/bin/env bash
# ==============================================================================
# Script: run_icc2.sh
# Purpose: Execute Synopsys IC Compiler II Physical Design Flow
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$SCRIPT_DIR/../../source_eda.sh" ]; then
    source "$SCRIPT_DIR/../../source_eda.sh" >/dev/null
fi

mkdir -p work logs outputs reports

if [ "$1" == "--gui" ]; then
    echo "Launching ICC2 GUI..."
    icc2_shell -gui &
else
    TCL_SCRIPT="${1:-icc2_template.tcl}"
    echo "=========================================================================="
    echo " Running Synopsys IC Compiler II (W-2024.09-SP1)"
    echo " Script: $TCL_SCRIPT"
    echo "=========================================================================="
    icc2_shell -64bit -f "$TCL_SCRIPT" | tee logs/icc2_flow.log
fi
