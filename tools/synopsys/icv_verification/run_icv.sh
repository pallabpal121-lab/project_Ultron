#!/usr/bin/env bash
# ==============================================================================
# Script: run_icv.sh
# Purpose: Execute Synopsys IC Validator Physical Verification
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$SCRIPT_DIR/../../source_eda.sh" ]; then
    source "$SCRIPT_DIR/../../source_eda.sh" >/dev/null
fi

mkdir -p work logs reports

echo "=========================================================================="
echo " Running Synopsys IC Validator (W-2024.09-3)"
echo " Arguments: $@"
echo "=========================================================================="

icv "$@"
