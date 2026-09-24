# ==============================================================================
# Cadence PVS Physical Verification Environment (DRC & LVS)
# Technology: SCL 180nm CMOS
# Tool: Cadence PVS 22.2 (64-bit)
# ==============================================================================

This directory provides execution wrappers for Cadence PVS Design Rule Check (DRC) and Layout-Versus-Schematic (LVS).

## Quick Start
```bash
# Source EDA environment
source ../../source_eda.sh

# Run PVS DRC on layout GDS
./run_pvs_drc.sh <layout.gds> <top_cell>

# Run PVS LVS
./run_pvs_lvs.sh <layout.gds> <schematic.sp> <top_cell>
```

## Features Supported
- Multi-threaded hierarchical DRC signoff.
- Pin-to-pin LVS matching with electrical parameter extraction.
- Antenna and density rule checks for SCL 180nm 4M1L backend.
