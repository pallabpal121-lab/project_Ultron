#!/usr/bin/env bash
# ==============================================================================
# Step 05: Integrate Digital ASIC GDS + Analog AFE Macro -> Full-Chip GDSII
# ==============================================================================
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"
make gds
