#!/usr/bin/env bash
# ==============================================================================
# Thesis 256 ASIC Digital Flow Environment Setup
# ==============================================================================

if [ -n "$BASH_VERSION" ]; then
    THIS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
elif [ -n "$ZSH_VERSION" ]; then
    THIS_DIR="$(cd "$(dirname "${(%):-%x}")" && pwd)"
else
    THIS_DIR="$(cd "$(dirname "$0")" && pwd)"
fi

export DIGITAL_ROOT="$THIS_DIR"
export FLOW_ROOT="$THIS_DIR"
export FLOW_CONFIG="$THIS_DIR/config/design_setup.tcl"
export FLOW_RUN_DIR="$THIS_DIR"

# Source master EDA environment
if [ -f "$DIGITAL_ROOT/../../../source_eda.sh" ]; then
    source "$DIGITAL_ROOT/../../../source_eda.sh"
elif [ -f "$HOME/.config/eda/env.sh" ]; then
    source "$HOME/.config/eda/env.sh"
fi

echo "[INFO] Digital Flow Environment configured for: $DIGITAL_ROOT"
