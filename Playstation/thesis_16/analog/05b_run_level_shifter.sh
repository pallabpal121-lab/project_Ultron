#!/usr/bin/env bash
# ==============================================================================
# Step 05b: SCL 180nm Custom Boundary 1.8V <-> 3.3V Level Shifters (HSPICE)
# ==============================================================================
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"
if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v hspice >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi
make level-shifter
