#!/usr/bin/env bash
# ==============================================================================
# Script: run_starrc.sh
# Purpose: Execute Synopsys StarRC Parasitic Extraction
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$SCRIPT_DIR/../../source_eda.sh" ]; then
    source "$SCRIPT_DIR/../../source_eda.sh" >/dev/null
fi

CMD_FILE="${1:-starrc.cmd}"
mkdir -p work logs outputs reports

echo "=========================================================================="
echo " Running Synopsys StarRC (W-2024.09-SP1)"
echo " Command File: $CMD_FILE"
echo "=========================================================================="

starrc_shell -64bit -f "$CMD_FILE" | tee logs/starrc.log
