# Stage 10b: Logical Equivalence Checking (Synopsys Formality)

This directory implements formal logical equivalence checking (LEC) for `asic` using **Synopsys Formality (`fm_shell`)** against reference RTL (`../00_rtl/asic.v`).

## Directory Structure

```text
10b_equivalence/
├── config/
│   └── design_setup.tcl -> ../../00_config/design_setup.tcl
├── logs/               # Execution logs (fm_rtl_vs_synth.log, fm_rtl_vs_dft.log, fm_rtl_vs_pnr.log)
├── reports/            # Summary, passing, and failing compare-point reports
├── scripts/
│   ├── common.tcl      # Environment, path validation, and DFT setup helpers
│   ├── run_lec.tcl     # Batch Formality verification script
│   └── gui.tcl         # Interactive Formality GUI launcher
├── work/               # Formality runtime work directories (per mode)
├── Makefile            # Stage automation targets
└── README.md           # Stage documentation
```

## Verification Checks

1. `make synth` (`rtl_vs_synth`): Reference RTL vs pre-DFT synthesized netlist (`asic_synth.v`) with `asic_syn.svf`.
2. `make dft` (`rtl_vs_dft`): Reference RTL vs scan-inserted netlist (`asic_scan.v`) with `asic_dft.svf`, constraining `test_se=0`, `test_mode=0`, and marking `test_so` don't-verify.
3. `make pnr` (`rtl_vs_pnr`): Reference RTL vs post-PnR routed netlist (`12_outputs/asic.v`) with `asic_dft.svf` and functional-mode DFT constraints.

## Quick Start

```bash
make all       # Run all three equivalence checks (synth, dft, pnr)
make pnr       # Run RTL vs post-PnR equivalence check only
make gui       # Open Formality GUI on rtl_vs_pnr (or LEC_MODE=rtl_vs_dft)
make clean     # Clean work/ and logs/ (preserves reports/)
```
