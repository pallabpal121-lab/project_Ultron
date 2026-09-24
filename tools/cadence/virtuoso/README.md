# ==============================================================================
# Cadence Virtuoso Custom IC Design Environment
# Technology: SCL 180nm CMOS (4 Metal, 1 Poly)
# Tool Suite: Cadence Virtuoso IC6.1.8
# ==============================================================================

This directory provides the standard Cadence Virtuoso configuration and launch infrastructure.

## Directory Structure
- `setup_virtuoso.sh` : Workspace setup and launch script.
- `cds.lib`           : Cadence library definition file mapping SCL 180nm and custom libraries.

## Quick Start
```bash
# 1. Source EDA environment
source ../../source_eda.sh

# 2. Launch Virtuoso in 64-bit mode
./setup_virtuoso.sh
```

## Features Supported
- **Schematic Capture (Virtuoso Composer)**: Full hierarchical design entry.
- **Analog Design Environment (ADE L / ADE Explorer)**: Interactive simulation with Spectre.
- **Virtuoso Layout Suite**: Custom IC layout, DRC/LVS integration via PVS and Assura.
- **AMS Designer Interface**: Hierarchy Editor (HED) for mixed-signal view binding (schematic, verilogams, symbol).
