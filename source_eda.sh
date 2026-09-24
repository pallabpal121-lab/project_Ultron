#!/usr/bin/env bash
# ==============================================================================
# Project Ultron / AMS_Project EDA Environment Setup Script
# Sources all Cadence and Synopsys EDA tools, PDKs, and License servers.
# Usage:
#   source source_eda.sh
# ==============================================================================

# Determine project directory
if [ -n "$BASH_VERSION" ]; then
    PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
elif [ -n "$ZSH_VERSION" ]; then
    PROJECT_DIR="$(cd "$(dirname "${(%):-%x}")" && pwd)"
else
    PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
fi

export PROJECT_ROOT="$PROJECT_DIR"
export AMS_PROJECT_ROOT="$PROJECT_DIR"

# Source the main EDA environment definition
if [ -f "$HOME/.config/eda/env.sh" ]; then
    source "$HOME/.config/eda/env.sh"
else
    export SYNOPSYS_ROOT="$HOME/Synopsys"
    export CADENCE_ROOT="$HOME/Cadence"
    export SYNOPSYS="$SYNOPSYS_ROOT"
    export INSTALL_DIR="$CADENCE_ROOT"

    export SNPSLMD_LICENSE_FILE="27020@14.139.1.126"
    export LM_LICENSE_FILE="5280@14.139.1.126"
fi

# 64-bit Architecture Configuration
export VCS_TARGET_ARCH="linux64"
export CDS_AUTO_64BIT="ALL"
if [ -d "$CADENCE_ROOT/Incisive_Simulation/tool/incisive152/tools.lnx86/bin/64bit" ]; then
    export PATH="$CADENCE_ROOT/Incisive_Simulation/tool/incisive152/tools.lnx86/bin/64bit:$PATH"
fi

# IC Validator PATH
export ICV_HOME="$HOME/Synopsys/ICValidator_Verification/tool/icv_install/icvalidator/W-2024.09-3"
export PATH="$ICV_HOME/bin:$ICV_HOME/bin/linux64:$PATH"

# PDK References & Paths
export SCL180_PDK="$SYNOPSYS_ROOT/SCLPDK_V3.0_KIT/scl180"
export SKY130_PDK="$SYNOPSYS_ROOT/PDK/sky130A"
export GF180_PDK="$SYNOPSYS_ROOT/PDK/gf180mcuC"
export CADENCE_FOUNDRY="$CADENCE_ROOT/PDK_Foundry/tool/foundry"
export ANALOG_PDK="$CADENCE_FOUNDRY/analog"
export DIGITAL_PDK="$CADENCE_FOUNDRY/digital"

# Print banner and status
echo "=========================================================================="
echo " Project Ultron - Cadence & Synopsys EDA Environment Loaded"
echo " Project Root: $PROJECT_ROOT"
echo "=========================================================================="
eda-status

echo ""
echo "Quick Start Commands:"
echo "  virtuoso &         - Launch Cadence Virtuoso (Schematic / Layout)"
echo "  custom_compiler &  - Launch Synopsys Custom Compiler"
echo "  dc_shell           - Launch Synopsys Design Compiler (Synthesis)"
echo "  icc2_shell         - Launch Synopsys IC Compiler II (PnR)"
echo "  pt_shell           - Launch Synopsys PrimeTime (STA)"
echo "  vcs                - Run Synopsys VCS HDL Simulator"
echo "  verdi &            - Launch Synopsys Verdi Debug Platform"
echo "  spectre            - Run Cadence Spectre Circuit Simulator"
echo "  hspice             - Run Synopsys HSPICE Simulator"
echo "  eda-status         - Show EDA tool location and license summary"
echo "=========================================================================="
