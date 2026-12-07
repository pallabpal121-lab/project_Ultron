#!/usr/bin/env bash
# ==============================================================================
# Step 04: Dual-Channel Pressure AFE Conditioning Stage (2.0x Gain + 12-bit ADC)
# ==============================================================================
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"
if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v hspice >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi
make afe-pressure
