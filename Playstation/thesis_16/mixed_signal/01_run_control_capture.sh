#!/usr/bin/env bash
# ==============================================================================
# Step 01: Capture Digital Control Signals & Export LTspice PWL Waveforms
# ==============================================================================
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"
if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v vcs >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi
make control
