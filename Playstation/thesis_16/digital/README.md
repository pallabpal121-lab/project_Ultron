# Thesis 16 Digital RTL-to-GDSII Flow (`asic`)

Numbered Synopsys RTL-to-GDSII implementation and signoff pipeline for `asic` targeting the SCL 180nm CMOS PDK (`tsl18fs120`, 4M1L metal stack). Every directory and execution wrapper follows sequential `00`..`12` flow order.

## Numbered Industry Flow Structure

| Step | Folder | Runner Script / Make Target | Tool / Purpose |
| --- | --- | --- | --- |
| `00` | `00_config/`, `00_constraints/`, `00_dv/`, `00_lib/`, `00_rtl/` | `00_preflight_check.sh` (`make preflight`) | Canonical single-source setup (`00_config/design_setup.tcl`), SDC (`20 MHz` / `50 ns` single `clk`), RTL (`asic.v`), testbenches/UVM, SCL 180nm `.db`/`.v`/NDM libraries & `scl180_4m1l.nxtgrd`. |
| `01` | `01_simulation/` | `01_run_rtl_simulation.sh` (`make sim`, `make uvm`) | Directed self-checking RTL verification (19 checks) + UVM-1.2 testbench & URG code/functional coverage (Synopsys VCS + URG). |
| `02` | `02_lint_cdc/` | `02_run_lint_cdc.sh` (`make lint-cdc`) | RTL Lint & Clock Domain Crossing verification (Synopsys VC SpyGlass). |
| `03` | `03_synthesis/` | `03_run_logic_synthesis.sh` (`make synth`) | Logic synthesis (`01_import`..`04_finish`) producing `asic_synth.v` (Synopsys Design Compiler). |
| `04` | `04_dft/` | `04_run_dft_scan_insertion.sh` (`make dft`) | Unified single-clock full-scan DFT insertion with reset AutoFix (`01_import`..`05_finish`, Synopsys TestMAX DFT). |
| `05` | `05_atpg/` | `05_run_atpg_pattern_gen.sh` (`make atpg`) | Stuck-at fault ATPG generation (`asic_patterns.stil`) + VCS serial scan verification (Synopsys TestMAX ATPG + VCS). |
| `06` | `06_pnr/` | `06_run_pnr_place_and_route.sh` (`make pnr`) | MCMM floorplan, placement, CTS, routing, filler insertion, and GDS/DEF/SDC/LVS-netlist export (`01_init_floorplan`..`05_finish_export_gds`, Synopsys IC Compiler II). |
| `07` | `07_extraction/` | `07_run_parasitic_extraction.sh` (`make starrc`) | 3D coupled parasitic RC extraction (`grdgenxo` NxtGrd + `StarXtract`) from ICC2 NDM database (`ss_125c` and `ff_m40c` SPEFs). |
| `08` | `08_sta/` | `08_run_timing_analysis_sta.sh` (`make sta`) | Multi-corner OCV (+/-10%) + SI crosstalk signoff STA (`SS 1.62 V / 125 C` & `FF 1.98 V / -40 C`) + noise + SDF v3.0 export (Synopsys PrimeTime). |
| `09` | `09_physical_verification/` | `09_run_physical_verification.sh` (`make icv`) | 45-rule foundry GDSII DRC (`icv`) & transistor-level LVS (`icv_nettran` + `icv` +/-2% W/L check). |
| `10` | `10_gls/` | `10_run_gate_level_simulation.sh` (`make gls`) | Post-layout SDF-backannotated GLS (`+define+neg_tchk +neg_tchk -negdelay`): SS Max SDF, FF Min SDF, and Post-PnR Scan ATPG on reordered scan chain (Synopsys VCS + TestMAX). |
| `11` | `11_reports/` | `11_generate_final_summary.sh` (`make summary`) | Consolidated per-stage reports and master signoff dashboard (`11_reports/final_summary.rpt`). |
| `12` | `12_outputs/` | Populated by Steps `03`..`08` | Signoff deliverables (`asic.gds`, `asic.def`, `asic.v`, `asic_lvs.v`, `asic.sdc`, `asic.spef`, `asic_ss_125c.spef`, `asic_ff_m40c.spef`, `asic_scan.v`, `asic_patterns.stil`). |

## Running the Digital Flow

From `digital/` (after `source ../../source_eda.sh`):

```bash
# Run complete RTL-to-GDSII signoff pipeline (Steps 00 through 11)
make all
# or: bash 00_run_entire_flow.sh

# Interactive layout viewer (opens ICC2 GUI on asic/finish)
make icc2-gui

# Clean temporary build workspaces or full generated outputs/reports
make clean
make clean-all
```

## Architecture & DFT Notes

- Every tool directory (`02_lint_cdc`..`09_physical_verification`) symlinks `config/design_setup.tcl` to `../../00_config/design_setup.tcl`.
- `00_rtl/asic.v` uses a single `20 MHz` crystal clock (`clk`, `50 ns` period): `actuator_pwm_gen` runs directly at `20 MHz` (`78.125 kHz` PWM carrier), while `controller` synchronously prescales `20 MHz / 1000 = 20 kHz` and generates single-cycle `f_sel` enable pulses (`10/5/2.5/1.25 kHz`) for `u_sensor` with zero async CDC crossings.
- A 2-stage reset synchronizer generates `rst_clk` on `clk`; Step `04_dft` enables DFT AutoFix (`test_mode` muxing `rst`) and excludes QN-only `sdcrn*`/`dfcrn*` cells during DFT compile so all 172 sequential elements stitch cleanly into 1 unified scan chain (`test_si -> test_so`).
- Physical `06_pnr` implements functional `03_synthesis/outputs/asic_synth.v` together with DFT ScanDEF (`asic_scan.scandef`) and `scl180_ss_ff.ndm` (dual-PVT `1.62 V / 125 C` SS + `1.98 V / -40 C` FF + frame views); `10_gls` generates post-PnR Scan ATPG patterns dynamically against `06_pnr/outputs/asic.v` to verify the physically reordered scan chain under SS SDF timing.
- Scope notes: `asic` is verified as a 69-pin core macro without an external I/O pad ring; `00_config/asic.upf` documents architectural multi-voltage intent because `tsl18fs120` has `0` MV/UPF cells.
