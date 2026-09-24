# ==============================================================================
# Cadence Spectre Circuit Simulator Environment
# Tool: Cadence Spectre 21.1 (64-bit)
# ==============================================================================

This directory provides automated execution scripts and SPICE/Spectre testbench templates for Cadence Spectre.

## Quick Start
```bash
# Source EDA environment
source ../../source_eda.sh

# Run sample AFE testbench with Spectre
./run_spectre.sh sample_afe_tb.scs
```

## Features Supported
- **Precision Analog Analysis**: Transient (`.tran`), DC Operating Point (`.dc`), AC small-signal (`.ac`), Noise (`.noise`).
- **Verilog-A Native Compilation**: Simulates compact sensor and behavioral models with AHDLCMI.
- **Monte Carlo & Corner Analysis**: Process corner sweeps (SS, TT, FF, FS, SF) and temperature sweeps (-40°C to 125°C).
- **Post-Layout Backannotation**: Native support for extracted DSPF and SPEF parasitics from Quantus QRC.
