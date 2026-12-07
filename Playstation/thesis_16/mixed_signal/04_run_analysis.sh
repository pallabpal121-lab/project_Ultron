#!/usr/bin/env bash
# ==============================================================================
# Step 04: Run Telemetry Analysis & Generate Mixed-Signal Summary Reports
# ==============================================================================
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"
make analyze
