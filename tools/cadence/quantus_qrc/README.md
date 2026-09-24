# ==============================================================================
# Cadence Quantus QRC Extraction Environment
# Technology: SCL 180nm CMOS
# Tool: Cadence Quantus QRC 21.2 (64-bit)
# ==============================================================================

This directory provides scripts and templates for post-layout parasitic extraction (RC, R-only, C-only).

## Quick Start
```bash
# Source EDA environment
source ../../source_eda.sh

# Run Quantus QRC parasitic extraction
./run_qrc.sh <layout.gds> <top_cell>
```

## Features Supported
- **Transistor-level & Gate-level Parasitic Extraction**: High-fidelity RC extraction.
- **Output Formats**: Standard Parasitic Exchange Format (SPEF), DSPF, and SPICE netlists.
- **Downstream Verification**: Backannotation into PrimeTime STA and Spectre simulation decks.
