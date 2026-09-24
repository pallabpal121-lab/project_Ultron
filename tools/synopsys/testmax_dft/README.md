# ==============================================================================
# Synopsys TestMAX DFT & ATPG Suite
# Tool: Synopsys TestMAX W-2024.09-SP1
# ==============================================================================

This directory provides execution wrappers for scan chain insertion and manufacturing test pattern generation.

## Quick Start
```bash
# Source EDA environment
source ../../source_eda.sh

# Run DFT scan insertion
./run_dft.sh --dft <script.tcl>

# Run ATPG pattern generation with TetraMAX
./run_dft.sh --atpg <script.tcl>
```

## Features Supported
- **DFT DRC Violation Fixing**: Resolves clock, reset, and tri-state controllability violations.
- **Multiplexed Flip-Flop Scan Insertion**: Automatically synthesizes scan chains with balanced length.
- **Stuck-At & Transition Delay Fault Coverage**: TetraMAX ATPG pattern generation with compact fault coverage reports.
