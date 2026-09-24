# ==============================================================================
# Synopsys Design Compiler Logic Synthesis Suite
# Technology: SCL 180nm CMOS
# Tool: Synopsys Design Compiler W-2024.09-SP1
# ==============================================================================

This directory provides automated scripts and TCL templates for commercial logic synthesis.

## Quick Start
```bash
# Source EDA environment
source ../../source_eda.sh

# Run logic synthesis
./run_dc.sh <tcl_script>

# Open Design Vision GUI
./run_dc.sh --gui
```

## Features Supported
- **SCL 180nm Library Mapping**: Maps to `tsl18fs120_scl_ss.db`, `tsl18fs120_scl_ff.db`, `tsl18fs120_typ.db`.
- **Topographical Optimization**: Supports compile_ultra with scan-ready flip-flop mapping.
- **Reporting**: Comprehensive area, timing QoR, clock gating, and power reports.
