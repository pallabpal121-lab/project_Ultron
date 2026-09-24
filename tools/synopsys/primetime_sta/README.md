# ==============================================================================
# Synopsys PrimeTime Static Timing Analysis Suite (STA)
# Technology: SCL 180nm CMOS
# Tool: Synopsys PrimeTime W-2024.09-SP1
# ==============================================================================

This directory provides signoff Static Timing Analysis scripts and templates.

## Quick Start
```bash
# Source EDA environment
source ../../source_eda.sh

# Run PrimeTime STA
./run_pt.sh <tcl_script>

# Open PrimeTime GUI
./run_pt.sh --gui
```

## Features Supported
- **Full Signoff STA**: Setup slack, hold slack, transition, capacitance, and fanout analysis.
- **Parasitic SPEF Backannotation**: Accurate delay calculation with extracted RC networks.
- **Multi-Corner Analysis**: Best-case (FF) and worst-case (SS) timing signoff.
