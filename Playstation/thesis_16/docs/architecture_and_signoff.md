# Thesis 16 Architecture, Flow Inventory, and Signoff Audit

This document records the verified engineering inventory, flow boundaries, power-intent status, DFT/physical-design scope, and migration roadmap for `Playstation/thesis_16`.

## 1. Stage-by-Stage Flow Inventory & Pass/Block Criteria

All commands below assume the Synopsys EDA environment has been sourced first:

- From `Playstation/thesis_16/`: `source ../../source_eda.sh`
- From `digital/`, `analog/`, or `mixed_signal/`: `source ../../../source_eda.sh`

### 1.1 Digital Core Macro Flow (`digital/`, targeting `asic` 69-pin core macro)

| Stage | Inputs | Outputs | Tool | Command (from `digital/`) | Pass / Block Criteria |
| --- | --- | --- | --- | --- | --- |
| `00` Preflight | `00_config/*`, `00_constraints/asic.sdc`, `00_rtl/asic.v`, `00_lib/*`, PDK tech/TLU+ | Validated paths & output dirs | Bash | `make preflight` | All 12 Synopsys binaries, SCL180 `.db`/`.v`/NDM/NxtGrd, RTL, SDC, config files exist |
| `01a` Directed RTL Sim | `00_rtl/asic.v`, `00_dv/testbenches/asic_tb.v` | `01_simulation/logs/vcs_sim.log`, `reports/sim_summary.rpt` | VCS (`W-2024.09`) | `make sim` | `RESULT: PASS`, `Total errors : 0`, `Total checks > 0` |
| `01b` Digital UVM Sim | `00_rtl/asic.v`, `00_dv/tb/top.sv`, `asic_if.sv`, `asic_test_pkg.sv` | `01_simulation/logs/uvm_*.log`, `reports/coverage_text/`, `reports/uvm_summary.rpt` | VCS + URG | `make uvm` | `UVM_ERROR : 0` and `UVM_FATAL : 0` in both `asic_default_test` and `asic_full_regression_test` |
| `01c` Behavioral AFE UVM (Supplemental) | `00_rtl/asic.v`, `mixed_signal/00_testbenches/afe_adc_behavioral_model.sv`, `00_dv/tb/top_afe.sv`, `afe_if.sv`, `asic_afe_test_pkg.sv` | `01_simulation/logs/uvm_behavioral_afe.log`, `reports/uvm_behavioral_afe_summary.rpt`, `reports/coverage_behavioral_afe/` | VCS + URG | `make uvm-afe` (or `make -C 01_simulation uvm-afe`) | `UVM_ERROR : 0`, `UVM_FATAL : 0`, `AFE_MODE0_PASS`, `AFE_MODE1_PASS`, `AFE_UVM_PASS` (functional model only) |
| `02` Lint & CDC | `00_rtl/asic.v`, `00_constraints/asic.sdc`, `.db` libs | `02_lint_cdc/reports/{lint,cdc}*.rpt`, `logs/vc_static.log` | VC SpyGlass (`W-2024.09`) | `make lint-cdc` | **Lint BLOCKED** when `vc_static/.../py_exec` is missing (`RTLCheckerSummary` 1 fatal); CDC passes separately (`0` errors, `1` clock domain) |
| `03` Logic Synthesis (Pre-DFT Baseline) | `00_rtl/asic.v`, `00_constraints/asic.sdc`, `tsl18fs120_scl_ss.db` | `03_synthesis/outputs/asic_synth.{v,sdc,ddc}`, `reports/03_*.rpt` | Design Compiler (`W-2024.09-SP1`) | `make synth` | Non-empty `asic_synth.v` and `03_area.rpt` (`743` cells, `21463.41 um^2`, `213.54 uW`) |
| `04` DFT Scan Insertion | `00_rtl/asic.v`, `00_constraints/asic.sdc`, `tsl18fs120_scl_ss.db` | `04_dft/outputs/asic_scan.{v,sdc,spf,scandef,ddc}`, `reports/05_finish/*` | TestMAX DFT / DC (`W-2024.09-SP1`) | `make dft` | `compile -scan` + `insert_dft` creates `1` chain (`test_si -> test_so`), `172` scan cells, reset AutoFix (`test_mode`), `753` cells (`26960.82 um^2`) |
| `05` ATPG & Serial Sim | `04_dft/outputs/asic_scan.{v,spf}`, `00_lib/tsl18fs120_scl.v` | `05_atpg/outputs/asic_patterns.stil`, `asic.faults`, `asic_patterns_tb.v`, `logs/atpg_sim.log` | TestMAX ATPG + `stil2verilog` + VCS | `make atpg` | Stuck-at ATPG (`43` patterns, `99.94%` coverage) + VCS serial scan `0` mismatches |
| `06` Physical PnR | `04_dft/outputs/asic_scan.{v,sdc,scandef}`, `00_config/power_plan.tcl`, `scl180_ss_ff.ndm`, `scl180_fill.ndm` | `06_pnr/outputs/asic.{gds,def,v,sdc,spef}` & `asic_lvs.v`, `reports/finish/*` | IC Compiler II (`W-2024.09-SP1`) | `make pnr` | `0` route DRCs, `0` opens, `0` antennas, `0` PG opens/floating wires, setup/hold slack >= 0 |
| `07` Parasitic Extraction | `06_pnr/work/asic.nlib` (`asic/finish`), `07_extraction/config/scl180_4m1l.{nxtgrd,map}` | `07_extraction/outputs/asic.{spef,spef -> ss_125c}`, `asic_ff_m40c.spef`, `reports/extraction_summary.rpt` | StarRC `StarXtract` (`W-2024.09-SP1`) | `make starrc` | `Status: PASS`, `791` nets, `0` shorts, `0` opens, coupled `Cc` + `R` present |
| `08` Multi-Corner STA | `06_pnr/outputs/asic.{v,sdc}`, `07_extraction/outputs/*.spef`, `tsl18fs120_scl_{ss,ff}.db` | `08_sta/outputs/asic_{ss,ff}.sdf`, `reports/04_signoff_mcmm_summary.rpt` | PrimeTime (`W-2024.09-SP1`) | `make sta` | `0` unclocked regs, `0` unconstrained endpoints, SS & FF setup/hold WNS >= 0, `0` timing/DRC violators |
| `09` Physical DRC / LVS | `06_pnr/outputs/asic.{gds,def,v}`, `asic_lvs.v`, foundry CDL, `rules/scl180_4lm_{drc,lvs}.rs` | `09_physical_verification/reports/{drc,lvs}_summary.rpt`, `icv_*.RESULTS` | IC Validator (`W-2024.09-3`) + `icv_nettran` | `make icv` | ICV DRC: `45` rules executed, `0` not executed, `0` DRCs (`CLEAN`); ICV LVS: `10876` devs, `4974` nets, `69` ports matched (`PASS`) |
| `10` Post-Layout GLS | `06_pnr/outputs/asic.v`, `08_sta/outputs/asic_{ss,ff}.sdf`, `04_dft/outputs/asic_scan.spf`, `asic_tb.v` | `10_gls/reports/gls{,_ff,_scan}_summary.rpt`, `logs/*.log` | VCS + TestMAX ATPG + `stil2verilog` | `make gls` | SS Max SDF `19/19`, FF Min SDF `19/19`, Post-PnR Scan (`52` patterns, `99.94%` cov, `0` mismatches), `0` SDF/timing violations |
| `11` Signoff Dashboard | Logs, reports, and deliverables from `01..10` and `12_outputs/` | `11_reports/final_summary.rpt` | Python 3 (`11_generate_final_summary.py`) | `make summary` | Exits `0` only if ALL required stages & deliverables pass; currently `FAIL` due to Stage `02` lint `BLOCKED` (`py_exec` missing) |

### 1.2 Analog Pre-Layout HSPICE Flow (`analog/`, `VDDA = 3.3 V`)

| Stage | Inputs | Outputs | Tool | Command (from `analog/`) | Pass / Fail Criteria |
| --- | --- | --- | --- | --- | --- |
| `01` Op-Amp AC | `01_opamp_ac/01_opamp_ac_characterization.sp`, SCL180 `tt_hv` | `01_opamp_ac/work/opamp_ac.{lis,ma0}` | HSPICE (`W-2024.09-2`) | `make opamp-ac` | `.lis` clean (`0` errors) and `.ma0` measurements valid |
| `02` Op-Amp Temp | `02_opamp_temp_sweep/02_opamp_temp_sweep.sp` (`-40 C .. +125 C`) | `02_opamp_temp_sweep/work/opamp_temp_sweep.{lis,ma0}` | HSPICE | `make opamp-temp` | `.lis` clean (`0` errors) and all 4 temperature rows valid |
| `03` Op-Amp PVT | `03_opamp_pvt/03_opamp_pvt_characterization.sp` (`TT`, `SS`, `FF`) | `03_opamp_pvt/work/opamp_pvt.{lis,ma0,ma1,ma2}` | HSPICE | `make opamp-pvt` | `.lis` clean (`0` errors) and all 3 `.alter` corner tables valid |
| `04` Pressure AFE | `04_afe_pressure/04_afe_pressure_tb.sp` (2.0x gain + behavioral `VOL` 12-bit ADC) | `04_afe_pressure/work/afe_pressure.{lis,mt0}` | HSPICE | `make afe-pressure` | `.lis` clean and `.mt0` gain/ADC checks valid |
| `05` Temp MUX + AFE | `05_afe_temperature_mux/05_afe_sensor_conditioning_tb.sp` (8-to-2 `nhv` MUX, 10.0x gain, Mode 0/1 U1 shunt) | `05_afe_temperature_mux/work/afe_sensor_conditioning.{lis,mt0}` | HSPICE | `make afe-temp` | `.lis` clean and Mode 0 active / Mode 1 U1 isolated |
| `05b` Boundary Level Shifters | `05b_level_shifter_1v8_3v3/05b_level_shifter_1v8_3v3.sp` (`n18`/`p18` + `nhv`/`phv`, `1.8 V <-> 3.3 V`) | `05b_level_shifter_1v8_3v3/work/level_shifter_1v8_3v3.{lis,mt0,mt1,mt2}` | HSPICE | `make level-shifter` | `.lis` clean across `TT`/`SS`/`FF`, 51/51 `.measure` checks pass |
| `06` Summary Parser | `.lis`, `.ma*`, `.mt*` from `01..05b` | `06_reports/analog_characterization_summary.rpt` | Python 3 (`06_parse_hspice_reports.py`) | `make report` | All 6 `.lis` files conclude with 0 errors and 0 failed `.measure` entries |

Note: `analog/00_schematics_ltspice/` contains reference LTspice schematics (`asic_pressure.asc`, `asic_temperature.asc`) and behavioral `flash_adc_12bit` subcircuits. No custom analog layout or analog PEX exists.

### 1.3 Mixed-Signal Flows (`mixed_signal/`)

| Path / Stage | Inputs | Outputs | Tool | Command (from `mixed_signal/`) | Pass / Scope Notes |
| --- | --- | --- | --- | --- | --- |
| `01` Control Capture | `digital/00_rtl/asic.v` (`PRESCALE_DIV=1`), `00_testbenches/tb_control_capture.v` | `01_control_capture/control_trace.csv` + `3.3 V` PWL `.txt` files | VCS + Python 3 | `make control` | Decoupled digital control trace; PWL maps logic `1` to `3.3 V` |
| `02` HSPICE AFE & ADC | `01_control_capture/*.txt`, `analog/00_sensor_data/{pressure,temperature}/*.txt` | `02_adc_interface/work/ms_afe_cosim.*`, `adc_samples.{csv,mem}`, `adc_source.txt` | HSPICE + Python 3 | `make adc` (via `make sim`) | Live `3.3 V` `nhv`/`phv` MUX + op-amp AFE (`2.0x` pressure with `0.5x` input scaling, `7.5x` temp `100k/650k`), Python 12-bit quantization |
| `03` PWM Closed Loop | `digital/00_rtl/asic.v`, `00_testbenches/tb_pwm_from_adc.v`, `02_adc_interface/adc_samples.mem` | `03_pwm_closed_loop/pwm_output.csv` | VCS | `make pwm` | Replays `200` ADC vectors at `1 us` intervals into digital RTL |
| `04` Telemetry Analysis | `02_adc_interface/adc_samples.csv`, `03_pwm_closed_loop/pwm_output.csv` | `04_analysis/analysis_report.md`, `mixed_signal_summary.txt`, optional `plots/*.png` | Python 3 | `make analyze` (`make plot`) | Verifies Mode 1 U1 isolation (`<= 64 LSB`) and records provenance |
| `05` Chip GDS Merge | `digital/12_outputs/asic.gds`, `digital/12_outputs/asic.def`, `digital/09_physical_verification/rules/scl180_4lm_drc.rs` | `05_chip_gds_integration/mixed_signal_top.gds`, `gds_integration_summary.rpt` | Python 3 + ICV | `make gds` | Merges real `asic` GDS (`274.72 x 270.80 um`) with **abstract** `analog_afe` macro stub (`170.00 x 130.00 um`, `30.0 um` gap); runs ICV 45-rule DRC only (no LVS) |
| Behavioral RTL Wrapper | `digital/00_rtl/asic.v` (`PRESCALE_DIV=1`), `00_testbenches/afe_adc_behavioral_model.sv`, `tb_asic_behavioral_afe.sv` | `03_pwm_closed_loop/behavioral_pwm.csv`, `03_pwm_closed_loop/logs/behavioral_sim.log` | VCS | `make behavioral` | Functional SV behavioral simulation only; not electrical/SPICE |

---

## 2. Simulation Architecture & True Integration Boundaries

The repository intentionally keeps **four distinct verification boundaries**:

1. **Pure Digital RTL/UVM (`digital/01_simulation`, `make sim` / `make uvm`)**:
   - `top.sv` binds only `asic_if` (`vif`) and `asic_test_pkg` to `asic dut` (`PRESCALE_DIV = 1000`).
   - All `digital_data[31:0]` and `data_valid` stimuli come from `asic_data_seq` (`asic_default_test`, `asic_full_regression_test`) and are checked cycle-accurately by `asic_scoreboard`.

2. **Behavioral AFE/ADC UVM Wrapper (`digital/01_simulation`, `make uvm-afe`)**:
   - Compiled separately using `top_afe.sv`, `afe_if.sv`, `asic_afe_test_pkg.sv`, `asic_behavioral_afe_test.sv`, and `mixed_signal/00_testbenches/afe_adc_behavioral_model.sv`.
   - **Data path**: `top_afe` reads `dut.mode_out_w` (hierarchical probe) and `vif.sensor_sel` into `afe_model`. Every `20` `clk` cycles (`1 us` at `20 MHz`), `top_afe` pulses `sample_strobe`, and `afe_model` drives `afe_vif.afe_data_valid` and `afe_vif.afe_digital_data`. `asic_behavioral_afe_test` polls `afe_vif.monitor_cb` and pushes each sample back into the DUT through UVM sequence `asic_data_write_seq` on `env.virtual_sequencer.data_seqr`.
   - **Standalone RTL variant (`mixed_signal`, `make behavioral`)**: `tb_asic_behavioral_afe.sv` connects `afe_model` outputs directly to `asic #(.PRESCALE_DIV(1))` ports without UVM sequence indirection and writes `03_pwm_closed_loop/behavioral_pwm.csv`.
   - **What `afe_adc_behavioral_model.sv` abstracts and does NOT model**:
     - Models ideal sensor voltage selection, ideal `2.0x` pressure / `7.5x` (`15/2`) temperature gains (matching `ms_afe_cosim.sp` linear swing), `3300 mV` (`VDDA_MV - VSSA_MV`) saturation clipping, ideal 12-bit quantization truncated (`>> 4`) to 8 bits per channel, Mode 1 U1 zero-clamping, and ideal voltage averaging when two sensors share `U2` in Mode 1.
     - Does **not** model transistor behavior, op-amp GBW/phase margin/slew, switch Ron/charge injection, analog contention, noise, settling time, `1.8 V <-> 3.3 V` voltage-level translation, or simultaneous electrical AMS/SPICE solving.

3. **File-Based Decoupled VCS <-> HSPICE Co-Simulation (`mixed_signal`, `make sim`)**:
   - Step `01` runs VCS (`tb_control_capture.v`, `PRESCALE_DIV = 1`) for `200 us` and exports `mode` and `sensor_sel[15:0]` as `3.3 V` SPICE PWL files.
   - Step `02` runs live Synopsys HSPICE (`ms_afe_cosim.sp`) using SCL180 `nhv`/`phv`/`res2t` models and `p1..p8` / `t1..t8` sensor waveforms, samples op-amp outputs every `1 us`, and quantizes in Python (`VREF = 3.3 V`). Note: `ms_afe_cosim.sp` and `afe_adc_behavioral_model.sv` both use `7.5x` temperature gain (`100k/650k` and `15/2`) so `t1..t8` (`0.156..0.368 V`) stay linear below `3.3 V`, whereas standalone `analog/05_afe_temperature_mux` characterizes `10.0x` (`100k/900k`) on DC inputs.
   - Step `03` runs VCS (`tb_pwm_from_adc.v`) reading `adc_samples.mem` at `1 us` intervals and logs `pwm_output.csv`.

4. **Standalone Analog HSPICE (`analog/`, `make all`)**:
   - Transistor-level pre-layout SPICE of the `3.3 V` op-amp and `nhv` MUX/AFE with behavioral `VOL` 12-bit ADC equations (`E_adc_*`).

### Proposed Production Mixed-Signal `chip_top` & `chip_pad_top` Wrappers

Neither `top_afe.sv` nor `tb_asic_behavioral_afe.sv` is a synthesizable or physical chip wrapper. Synthesizable structural wrappers and IEEE 1801 UPF 2.1 intent are provided in `mixed_signal/00_rtl/chip_top.v`, `mixed_signal/00_rtl/analog_afe_bb.v`, `mixed_signal/00_rtl/chip_top.upf`, and `mixed_signal/00_rtl/chip_pad_top.v` (`make check-chip-top` runs VCS elaboration; `make check-lp` runs `vcs -upf`, `vc_static_shell check_lp -stage upf`, and `dc_shell` linking against `tsl18fs120_scl_ss.db` + `tsl18cio250_max.db` + `check_upf`). These remain non-PnR structural checks until `analog_afe` physical/timing views exist:
- **Submodules & Real Boundary Hardware on SCL 180nm (`scl180`)**:
  - `u_digital_core` (`asic` macro: `1.8 V` `VDD`/`VSS`, `04_dft` scan-stitched, kept untouched at `69` pins; `chip_top.v` shadows `mode_ctrl_lv` synchronously from `clk`/`rst`/`mode_wr`/`mode_in` to avoid `VER-264` hierarchical references, with an explicit 70th-pin `mode_out` port recommended before full tapeout spin)
  - `u_analog_afe` (`analog_afe` hard macro: `3.3 V` `VDDA`/`VSSA`, currently a `(* blackbox *)` shell requiring characterized `.lib`/`.db`, `.lef`, `.gds`, `.cdl`, and Verilog/Verilog-AMS view)
  - Custom `1.8 V <-> 3.3 V` boundary level shifters (`analog/05b_level_shifter_1v8_3v3/`): because `tsl18fs120` ships `0` MV standard cells anywhere in `SCLPDK_V3.0_KIT`, `n18`/`p18` + `nhv`/`phv` DCVS (`1.8 V -> 3.3 V`) and thick-oxide (`3.3 V -> 1.8 V`) shifters bridge the `asic <-> analog_afe` boundary inside the custom macro interface and are HSPICE-verified across `TT`, `SS`, and `FF`
  - Real `tsl18cio250` I/O Pad Frame (`chip_pad_top.v`): wraps `chip_top` with `pc3d01` (`3.3 V -> 1.8 V` digital input), `pc3o01` (`1.8 V -> 3.3 V` digital output), and `pc3d00` (unbuffered direct analog pass-through ESD pads), plus physical power/ground/cut ring cells (`pvdc`/`pv0c`/`pvda`/`pv0a`, `apvdi`/`apv0i`/`apvda`/`apv0a`, `apfeedendringl`/`apfeedendringr`) during IO ring placement.

---

## 3. Power Intent (UPF) & Voltage-Crossing Audit

- **Verified Implementation Status**:
  - **Single-rail `1.8 V` implementation only**: `digital/00_config/power_plan.tcl` creates only `VDD` (`1.8 V`) and `VSS` (`0 V`) rings, M2 mesh, and M1 standard-cell rails.
  - **UPF is NOT consumed by any flow stage**: `digital/00_config/design_setup.tcl` defines `UPF_FILE` (`digital/00_config/asic.upf`) and `00_preflight_check.sh` checks that it exists, but **no script in `02_lint_cdc` through `10_gls` calls `read_upf` or `load_upf`**. Both `03_synthesis/logs/dc_all.log` and `04_dft/logs/dft_all.log` explicitly report `Design with UPF Data | false`.
  - **Library capability check**: Inspection across `SCLPDK_V3.0_KIT/scl180` confirms `tsl18fs120` has `534` `1.8 V` single-rail cells (`0` `pg_pin` definitions and `0` MV/UPF cells; `aon211*` are plain AND-OR-NOR gates), while `iopad/cio250` supplies `3.3 V <-> 1.8 V` perimeter I/O pads (`0` `pg_pin` entries) and `ts18sl_scl.lib` provides both `1.8 V` (`n18`/`p18`) and `3.3 V` (`nhv`/`phv`) analog/custom transistors.
  - **UPF intent & LP check status**: Both `digital/00_config/asic.upf` (architectural sleep/isolation/shifter core spec) and `mixed_signal/00_rtl/chip_top.upf` (dual-rail `1.8 V` core + `3.3 V` AFE spec matching real SCL 180nm custom boundary shifters) use clean IEEE 1801 UPF 2.1 supply sets (`SS_DIG`/`SS_ANA`), pass `vc_static_shell check_lp -stage upf` (`0` errors), `dc_shell load_upf + check_upf` (`0` errors), and `vcs -upf` via `make check-lp`. Because `tsl18fs120` lacks MV stdcells and `analog_afe` lacks `.db`/`.lef`/`.gds`/`.cdl`, automated DC/ICC2 MV cell insertion (`LVL`/`ISO`/`HDR`/`RET`) is not executed on the silicon netlist.

- **Concrete Prerequisites for Future Multi-Voltage Signoff**:
  1. Obtain/characterize SCL 180nm MV standard-cell views (`.db`, `.lef`, `.gds`, `.cdl`, `.v`) for `LVL_H2L`, `LVL_L2H`, `ISO`, `HDR` power switch, `AON` buffer, and `RET` flop cells.
  2. Partition chip-top RTL (`chip_top`) into `PD_DIGITAL` (`VDD_GATED`), `PD_AON` / `PD_TOP` (`VDD`), and `PD_ANALOG` (`VDDA` macro).
  3. Enable `load_upf` / `read_upf` in Design Compiler (`03_synthesis`), TestMAX DFT (`04_dft`), ICC2 (`06_pnr`), PrimeTime (`08_sta`), and VCS-NLP (`01_simulation`/`10_gls`).
  4. Verify static low-power rules (VC LP / SpyGlass LP), power-aware simulation (`+vcs+lp` / UPF corruption checks), and multi-supply transistor LVS (`VDD`, `VDD_GATED`, `VDDA`, `VSS`, `VSSA`).

---

## 4. DFT & Physical Design Scope Audit

- **Netlist Hand-off Truth**:
  - `03_synthesis` compiles `00_rtl/asic.v` -> `asic_synth.v` (`743` cells, `21463.41 um^2`, `213.54 uW`). This serves as the pre-DFT RTL synthesis baseline.
  - `04_dft` re-compiles `00_rtl/asic.v` from RTL using `compile -scan` and `insert_dft`, producing `04_dft/outputs/asic_scan.v` (`753` cells, `26960.82 um^2`, `1` unified scan chain of `172` flip-flops from `test_si` to `test_so`, `test_se`, and reset AutoFix via `test_mode`), plus `asic_scan.sdc`, `asic_scan.spf`, and `asic_scan.scandef`.
  - `06_pnr` implements **`04_dft/outputs/asic_scan.v`** together with `asic_scan.sdc` and `asic_scan.scandef` (via `NETLIST_FILES` in `00_config/design_setup.tcl`), NOT `asic_synth.v`.
  - `07_extraction`, `08_sta`, `09_physical_verification`, and `10_gls` operate exclusively on the post-PnR `69`-pin `asic` digital core macro (`3005` standard-cell instances including fillers, `10876` transistors in ICV LVS).
- **Analog Macro Scope**:
  - `analog_afe` receives **no** scan insertion, **no** ATPG, **no** digital PnR, **no** StarRC SPEF extraction, **no** PrimeTime STA, and **no** transistor-level ICV LVS.
  - `mixed_signal/05_chip_gds_integration/mixed_signal_top.gds` places an abstract `170.00 x 130.00 um` `analog_afe` floorplan stub above `asic` (`30.0 um` channel gap, N-Well guard ring) and runs ICV 45-rule DRC only.

---

## 5. Repository Organization & Safe Migration Plan

The existing numbered stage structure (`digital/00..12`, `analog/00..06`, `mixed_signal/00..05`) is preserved to avoid breaking paths across ~50 scripts and Makefiles or losing existing signoff outputs. Within this layout:
- **Sources / Configs / Scripts**: `00_*` folders and stage `scripts/` / `rules/` / `config/`.
- **Transient Scratch**: `work/`, `logs/`, `csrc/`, `*.daidir/`, `simv*`, `work_drc/`, `oa_view/`, `*.nlib/`, `*.vcd`, and crash dumps are excluded in `.gitignore` and removed by `make clean`.
- **Generated Deliverables & Reports**: `digital/11_reports/`, `digital/12_outputs/`, `analog/06_reports/`, `mixed_signal/04_analysis/`, and `mixed_signal/05_chip_gds_integration/` remain preserved and are only removed by explicit `make clean-all`.

### Safe Future Migration Plan (Optional Repository Slimming)

If the team later wishes to decouple large binary/generated signoff deliverables from Git history or adopt a strict `src/` + `sim/` + `impl/` + `artifacts/` layout:
1. Archive a release tag on the current commit preserving all `digital/12_outputs/` and `digital/11_reports/` baseline artifacts.
2. Redirect stage copy targets in `digital/Makefile` and `01..11` shell scripts into a single gitignored `artifacts/` directory (`artifacts/digital/{reports,outputs}`, `artifacts/analog`, `artifacts/mixed_signal`), keeping `12_outputs` / `11_reports` as gitignored or symlinked locations.
3. Run `git rm -r --cached` on generated stage `outputs/`, `reports/`, `11_reports/`, `12_outputs/`, and `mixed_signal_top.gds` only after CI/automated regression verifies end-to-end regeneration.
4. *(Completed for active Tcl/Bash/Python/SPICE scripts)* All active flow scripts and analog SPICE decks now resolve PDK paths through `$SCL180_PDK` (with local fallback defaults); only local `.ndm`/`.db`/`.v` library symlinks inside `digital/00_lib/` remain workstation-bound.
