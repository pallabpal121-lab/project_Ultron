# ==============================================================================
# Cadence Incisive AMS Designer Environment
# Tool: Cadence Incisive 15.2 (irun / ncsim 64-bit)
# ==============================================================================

This directory provides scripts and configuration for running mixed-signal AMS simulations using Cadence Incisive.

## Quick Start
```bash
# Source EDA environment
source ../../source_eda.sh

# Run mixed-signal simulation
./run_ams.sh <top_module> [verilog/ams files]
```

## Configuration Files
- `cds_ams.lib`: Library definition file mapping design libraries.
- `hdl.var`: Variables controlling views and cell search orders for mixed-signal resolution.
- `run_ams.sh`: Production runner for `irun -64bit -ams`.
