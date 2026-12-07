#!/usr/bin/env bash
# ==============================================================================
# Step 03: Op-Amp PVT Corner Sweep (TT 3.3V/25C, SS 3.0V/125C, FF 3.6V/-40C)
# ==============================================================================
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"
if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v hspice >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi
make opamp-pvt
