#!/usr/bin/env bash
# ==============================================================================
# Script: setup_virtuoso.sh
# Purpose: Initialize and launch Cadence Virtuoso IC618 in 64-bit mode
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$SCRIPT_DIR/../../source_eda.sh" ]; then
    source "$SCRIPT_DIR/../../source_eda.sh" >/dev/null
fi

export CDS_AUTO_64BIT=ALL
export CDS_Netlisting_Mode=Analog

mkdir -p "$SCRIPT_DIR/thesis_256_custom"

echo "=========================================================================="
echo " Launching Cadence Virtuoso (IC6.1.8 64-bit)"
echo " Working Directory: $SCRIPT_DIR"
echo " cds.lib:           $SCRIPT_DIR/cds.lib"
echo "=========================================================================="

virtuoso -64 &
