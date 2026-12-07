#!/usr/bin/env bash
# ==============================================================================
# Step 06: Parse HSPICE Measurements & Generate Analog Characterization Summary
# ==============================================================================
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"
make report
