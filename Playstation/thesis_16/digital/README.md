# Thesis 16 Digital RTL-to-GDSII Flow (`asic`)

Numbered Synopsys RTL-to-GDSII implementation and signoff pipeline for the `asic` 69-pin digital core macro targeting the SCL 180nm CMOS PDK (`tsl18fs120`, 4M1L metal stack, `1.8 V` single-rail).

## Numbered Flow Structure

| Step | Folder | Runner Script / Make Target | Tool / Purpose |
| --- | --- | --- | --- |
| `00` | `00_config/`, `00_constraints/`, `00_dv/`, `00_lib/`, `00_rtl/` | `00_preflight_check.sh` (`make preflight`) | Canonical setup (`00_config/design_setup.tcl`), SDC (`20 MHz` / `50 ns` single `clk`), RTL (`asic.v`), testbenches/UVM, SCL 180nm `.db`/`.v`/NDM libraries & `scl180_4m1l.nxtgrd`. |
| `01` | `01_simulation/` | `01_run_rtl_simulation.sh` (`make sim`, `make uvm`, `make uvm-afe`) | Directed self-checking RTL verification (19 checks) + pure digital UVM-1.2 & URG coverage (`top.sv` + `asic_if.sv`), plus separate supplemental `uvm-afe` behavioral AFE wrapper (`top_afe.sv` + `afe_if.sv`). |
| `02` | `02_lint_cdc/` | `02_run_lint_cdc.sh` (`make lint-cdc`) | RTL Lint & CDC checks (Synopsys VC SpyGlass `X-2025.06-SP2-5`: separate Lint and CDC runs, `0` errors / `0` fatals). |
| `03` | `03_synthesis/` | `03_run_logic_synthesis.sh` (`make synth`) | Pre-DFT RTL logic synthesis baseline (`01_import`..`04_finish`) producing `asic_synth.v` (`743` cells, `21463.41 um^2`). |
| `04` | `04_dft/` | `04_run_dft_scan_insertion.sh` (`make dft`) | Re-compiles `00_rtl/asic.v` with `compile -scan` and reset AutoFix (`test_mode`) -> `asic_scan.v` (`753` cells, `1` scan chain of `172` flip-flops), `asic_scan.spf`, `asic_scan.scandef`, `asic_scan.sdc`. |
| `05` | `05_atpg/` | `05_run_atpg_pattern_gen.sh` (`make atpg`) | Stuck-at fault ATPG (`asic_patterns.stil`, `43` patterns, `99.94%` coverage) + VCS serial scan verification (`0` mismatches). |
| `06` | `06_pnr/` | `06_run_pnr_place_and_route.sh` (`make pnr`) | MCMM PnR implementing `04_dft/outputs/asic_scan.v` + `asic_scan.sdc` + `asic_scan.scandef` (`scl180_ss_ff.ndm`, single-rail `1.8 V` `power_plan.tcl`) -> `asic.{gds,def,v,sdc}` & `asic_lvs.v`. |
| `07` | `07_extraction/` | `07_run_parasitic_extraction.sh` (`make starrc`) | StarRC `StarXtract` 3D coupled RC extraction from ICC2 NDM `asic/finish` (`ss_125c` and `ff_m40c` SPEFs). |
| `08` | `08_sta/` | `08_run_timing_analysis_sta.sh` (`make sta`) | PrimeTime multi-corner OCV (`+/-10%`) + SI crosstalk STA (`SS 1.62 V / 125 C` & `FF 1.98 V / -40 C`) + SDF v3.0 export. |
| `09` | `09_physical_verification/` | `09_run_physical_verification.sh` (`make icv`) | IC Validator 45-rule GDSII DRC & `icv_nettran` + ICV transistor-level LVS (`+/-2%` W/L check). |
| `10` | `10_gls/` | `10_run_gate_level_simulation.sh` (`make gls`) | Post-layout SDF-backannotated GLS (`+define+neg_tchk +neg_tchk -negdelay`): SS Max SDF, FF Min SDF, and Post-PnR Scan ATPG (`52` patterns) on reordered scan chain. |
| `10b` | `10b_equivalence/` | `10b_run_equivalence.sh` (`make lec`) | Formal Logical Equivalence Checking (Synopsys Formality): RTL vs pre-DFT synthesis (`asic_synth.v`), DFT scan (`asic_scan.v`), and post-PnR (`asic.v`). |
| `11` | `11_reports/` | `11_generate_final_summary.sh` (`make summary`) | Consolidated per-stage reports and strict master verdict (`11_reports/final_summary.rpt`). |
| `12` | `12_outputs/` | Populated by Steps `03`..`08` | Signoff deliverables (`asic.gds`, `asic.def`, `asic.v`, `asic_lvs.v`, `asic.sdc`, `asic.spef`, `asic_ss_125c.spef`, `asic_ff_m40c.spef`, `asic_scan.v`, `asic_patterns.stil`). |

## Running the Digital Flow

From `digital/` (after `source ../../../source_eda.sh`):

```bash
# Run complete RTL-to-GDSII pipeline (Steps 00-11)
make all

# Individual stages
make sim         # Directed RTL simulation (19 checks)
make uvm         # Pure digital UVM-1.2 regression + URG coverage
make uvm-afe     # Supplemental behavioral AFE/ADC UVM integration test
make summary     # Regenerate 11_reports/final_summary.rpt
make icc2-gui    # Open ICC2 GUI on asic/finish

# Cleaning
make clean       # Clean temporary work/ and logs/ (preserves reports/ and outputs/)
make clean-all   # Clean temporary files AND consolidated outputs/reports
```

## Behavioral AFE/ADC UVM Wrapper (`make uvm-afe`)

`make -C 01_simulation uvm-afe` (or `make -C digital uvm-afe`) compiles `top_afe.sv` with `afe_if.sv`, `asic_afe_test_pkg.sv`, `asic_behavioral_afe_test.sv`, and `../mixed_signal/00_testbenches/afe_adc_behavioral_model.sv`, keeping the pure digital UVM testbench (`top.sv` + `asic_if.sv` + `asic_test_pkg.sv`) isolated and unchanged.

- **Data flow**: `top_afe` reads `dut.mode_out_w` and `vif.sensor_sel` into `afe_model`. On `sample_strobe` (every `20` clock cycles / `1 us`), `afe_model` drives `afe_vif.afe_data_valid` and `afe_vif.afe_digital_data`. `asic_behavioral_afe_test` monitors `afe_vif.monitor_cb` and injects those samples into the DUT via `asic_data_write_seq` -> `asic_data_driver` -> `vif.data_cb`.
- **Scope**: Functional behavioral model only (`2x`/`10x` ideal gain, `3.3 V` clipping, 12-bit quantization shifted to 8 bits, ideal Mode 1 `U2` voltage averaging). It does not model analog transistor behavior, settling, noise, electrical voltage coupling, or simultaneous AMS/SPICE simulation.

## Architecture, Power Intent & DFT Scope Notes

- **Single-Clock Architecture**: `00_rtl/asic.v` uses one `20 MHz` clock (`clk`, `50 ns`): `actuator_pwm_gen` runs directly at `20 MHz` (`78.125 kHz` PWM carrier), and `controller` synchronously prescales `20 MHz / 1000 = 20 kHz` with single-cycle `f_sel` enable pulses (`10/5/2.5/1.25 kHz`), with zero CDC crossings and a 2-stage async-assert / sync-deassert reset synchronizer (`rst_clk`).
- **DFT & PnR Hand-Off**: `04_dft` compiles `00_rtl/asic.v` with `compile -scan` (excluding QN-only `sdcrn*`/`dfcrn*` cells and muxing internal `rst` via `test_mode`) so all `172` sequential elements stitch into 1 scan chain (`test_si -> test_so`). **`06_pnr` implements `04_dft/outputs/asic_scan.v`** together with `asic_scan.sdc` and `asic_scan.scandef` (via `00_config/design_setup.tcl`), NOT `asic_synth.v`.
- **Single-Rail Power Scope**: Every tool directory symlinks `config/design_setup.tcl` to `../../00_config/design_setup.tcl`, which lists `UPF_FILE` (`00_config/asic.upf`). However, **no synthesis, DFT, PnR, STA, or GLS script loads `asic.upf`** (`Design with UPF Data | false`), `tsl18fs120` has `0` MV/UPF cells, and `power_plan.tcl` creates single-rail `1.8 V` `VDD`/`VSS` only. See [../docs/architecture_and_signoff.md](../docs/architecture_and_signoff.md) for the multi-voltage roadmap.
- **Macro Boundary**: `asic` is verified as a `69`-pin digital core macro (without I/O pad ring or ESD cells).
