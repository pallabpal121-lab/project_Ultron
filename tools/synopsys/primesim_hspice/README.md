# ==============================================================================
# Synopsys PrimeSim & HSPICE Precision Circuit Simulation Suite
# Tools: Synopsys HSPICE W-2024.09-2 & PrimeSim W-2024.09-2
# ==============================================================================

This directory provides scripts and templates for high-accuracy analog and mixed-signal SPICE simulation.

## Quick Start
```bash
# Source EDA environment
source ../../source_eda.sh

# Run HSPICE simulation
./run_hspice.sh <circuit.sp>

# Run PrimeSim simulation
./run_primesim.sh <circuit.sp>
```

## Features Supported
- **Gold Standard Circuit Simulation**: High-accuracy transistor-level convergence.
- **Verilog-A Compact Modeling**: Direct simulation of multi-physics transducers and behavioral blocks.
- **Multi-Core Acceleration**: Accelerated simulation with multi-threaded solver engines (`-mt`).
