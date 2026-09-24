# ==============================================================================
# Synopsys VCS & Verdi Simulation & Debugging Suite
# Tool: Synopsys VCS W-2024.09 & Verdi W-2024.09-1 (64-bit)
# ==============================================================================

This directory provides scripts for high-performance RTL and Gate-Level Simulation with VCS, alongside Verdi interactive waveform and schematic debugging.

## Quick Start
```bash
# Source EDA environment
source ../../source_eda.sh

# Run VCS simulation with FSDB dumping
./run_vcs.sh

# Launch Verdi to debug waveforms and schematic hierarchy
./run_verdi.sh
```

## Features Supported
- **Unified 64-bit Compilation**: Native 64-bit execution with fast incremental compile (`-kdb`).
- **Verdi Knowledge Database (KDB)**: Full elaboration capture for instantaneous schematic tracing and state-machine inspection.
- **FSDB Waveform Dumping**: Fast signal database dumping for deep signal inspection.
