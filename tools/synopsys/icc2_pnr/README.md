# ==============================================================================
# Synopsys IC Compiler II Physical Design Suite (Place & Route)
# Technology: SCL 180nm CMOS (4M1L)
# Tool: Synopsys ICC2 W-2024.09-SP1
# ==============================================================================

This directory provides scripts and templates for Place and Route (PnR) flow.

## Quick Start
```bash
# Source EDA environment
source ../../source_eda.sh

# Run PnR flow in batch mode
./run_icc2.sh <tcl_script>

# Open ICC2 GUI
./run_icc2.sh --gui
```

## Flow Steps
1. **Init**: Read NDM reference libraries, Verilog netlist, and SDC constraints.
2. **Floorplan**: Define core boundaries, power rings, and IO pins.
3. **Place**: Standard cell placement with scan chain reordering.
4. **CTS**: Clock Tree Synthesis with target skew and latency constraints.
5. **Route**: Global and detailed routing with antenna rule compliance.
6. **Finish**: DRC fix, metal filling, and GDS/OASIS/DEF streaming.
