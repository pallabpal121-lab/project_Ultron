# ==============================================================================
# Synopsys IC Validator Physical Verification Suite (DRC / LVS)
# Technology: SCL 180nm CMOS
# Tool: Synopsys IC Validator W-2024.09-3
# ==============================================================================

This directory provides scripts and templates for signoff DRC and LVS checks using Synopsys IC Validator.

## Quick Start
```bash
# Source EDA environment
source ../../source_eda.sh

# Run ICV DRC
./run_icv.sh -drc <runset_file> <gds_file>

# Run ICV LVS
./run_icv.sh -lvs <runset_file> <gds_file> <schematic.sp>
```

## Features Supported
- Multi-core high-throughput physical DRC signoff.
- Multi-finger transistor and passive component extraction and LVS verification.
- Integrated error viewing with ICV VUE.
