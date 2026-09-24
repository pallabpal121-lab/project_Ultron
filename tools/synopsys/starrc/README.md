# ==============================================================================
# Synopsys StarRC Parasitic Extraction Suite
# Technology: SCL 180nm CMOS
# Tool: Synopsys StarRC W-2024.09-SP1
# ==============================================================================

This directory provides scripts and command templates for golden signoff parasitic RC extraction.

## Quick Start
```bash
# Source EDA environment
source ../../source_eda.sh

# Run StarRC extraction
./run_starrc.sh <starrc_cmd_file>
```

## Features Supported
- **Gold Signoff RC Extraction**: Accurate device and interconnect capacitance calculation using SCL 180nm TLUplus models.
- **Output Formats**: Multi-corner SPEF (`.spef`), DSPF netlists.
