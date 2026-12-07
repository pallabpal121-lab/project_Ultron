#!/usr/bin/env bash
# ==============================================================================
# Step 05: 8-to-2 Temperature MUX + AFE (10.0x) + Mode 0/1 U1 Isolation
# ==============================================================================
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"
if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v hspice >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi
make afe-temp
