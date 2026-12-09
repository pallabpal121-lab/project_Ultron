# Thesis 16 Mixed-Signal Verification & Full-Chip GDS Integration

Numbered file-based digital/analog co-simulation flow, supplemental behavioral RTL wrapper, and chip-floorplan GDSII merge pipeline for `asic` (`1.8 V` digital core) and `analog_afe` (`3.3 V` analog front-end).

## Numbered Flow Structure

| Step | Folder | Runner Script / Make Target | Purpose |
| --- | --- | --- | --- |
| `00` | `00_scripts/`, `00_rtl/`, `00_testbenches/` | `make check-chip-top`, `make check-lp` | Decoupled VCS <-> HSPICE driver (`run_mixed_signal_flow.py`), synthesizable `chip_top.v` / `chip_pad_top.v` (`cio250`) / `analog_afe_bb.v` / `chip_top.upf`, behavioral model (`afe_adc_behavioral_model.sv`), and testbenches (`tb_control_capture.v`, `tb_pwm_from_adc.v`, `tb_asic_behavioral_afe.sv`). |
| `01` | `01_control_capture/` | `01_run_control_capture.sh` (`make control`) | Synopsys VCS simulation of `digital/00_rtl/asic.v` (`20 MHz` `clk`, `PRESCALE_DIV=1` for `200 us` window) capturing `sensor_sel[15:0]` & `mode` into `control_trace.csv` and `3.3 V` SPICE PWL waveforms. |
| `02` | `02_adc_interface/` | `02_run_adc_interface.sh` (`make adc`) | Live Synopsys HSPICE simulation of SCL 180nm `3.3 V` `nhv`/`phv` 8-to-2 MUX + op-amp AFE (`2.0x` pressure gain with `0.5x` input scaling; `7.5x` temp gain `100k/650k`) driven by Step `01` PWL controls and `p1..p8` / `t1..t8` sensor waveforms (`VREF = 3.3 V`), producing `adc_samples.{csv,mem}`. |
| `03` | `03_pwm_closed_loop/` | `03_run_pwm_closed_loop.sh` (`make pwm`) | Synopsys VCS closed-loop PWM simulation (`tb_pwm_from_adc.v`, `PRESCALE_DIV=1000`) reading `02_adc_interface/adc_samples.mem` and writing `pwm_output.csv`. |
| `04` | `04_analysis/` | `04_run_analysis.sh` (`make analyze`, `make plot`) | Telemetry analysis (`04_analyze_data.py`), optional plotting (`04_plot_waveforms.py`), Markdown `analysis_report.md`, and `mixed_signal_summary.txt`. |
| `05` | `05_chip_gds_integration/` | `05_run_chip_gds_integration.sh` (`make gds`, `make view`) | Merges `digital/12_outputs/asic.gds` (`10000 DBU/um`) + **abstract** `analog_afe` macro floorplan stub (`170.00 x 130.00 um`, `30.0 um` channel gap, N-well guard ring, `M2`/`M3` interconnect stubs, dual `TOP_M` rings, bottom PWM pads) into `mixed_signal_top.gds`, checks 45 foundry DRC rules via Synopsys `icv` (no full-chip LVS), and opens layout in Custom Compiler (`make view`). |

## Behavioral RTL Simulation (`make behavioral`)

Run `make behavioral` from `mixed_signal/` to simulate `digital/00_rtl/asic.v` (`PRESCALE_DIV=1`) wired directly to `afe_adc_behavioral_model.sv` via `tb_asic_behavioral_afe.sv`. The model converts selected sensor millivolts through ideal `2.0x` pressure / `7.5x` (`15/2`) temperature gains (matching `ms_afe_cosim.sp` linear swing), `3.3 V` clipping, and 12-bit ADC quantization (top 8 bits packed), driving `data_valid` and `digital_data[31:0]`. When Mode 1 selects two sensors onto `U2`, it averages their ideal millivolt values (no switch resistance or analog contention). It checks Mode 0 `U1`/`U2` activity, Mode 1 `U1` isolation, and PWM output activity, writing `03_pwm_closed_loop/behavioral_pwm.csv`.

**Important Scope Distinction**:
- Both `mixed_signal make behavioral` and `digital/01_simulation make uvm-afe` are functional behavioral checks, NOT simultaneous electrical AMS/SPICE co-simulation. They assume digital interface compatibility (`1.8 V` vs `3.3 V`) and omit noise, settling, loading, and level-shifter delays.
- `mixed_signal make sim` runs the **decoupled file-based** VCS -> PWL -> HSPICE -> quantized `adc_samples.mem` -> VCS replay loop (not simultaneous analog-digital time-step coupling).
- `mixed_signal make gds` uses **abstract floorplan geometry** for `analog_afe` and checks ICV DRC only; it is not a physical transistor-level analog implementation or chip-level LVS signoff.

## Running the Mixed-Signal Flow

From `mixed_signal/` (after `source ../../../source_eda.sh` and ensuring `digital/12_outputs/asic.gds` exists):

```bash
# Run complete Steps 01 through 05 end-to-end (file-based VCS+HSPICE + abstract GDS merge)
make all
# or: bash 00_run_entire_flow.sh

# Run file-based co-simulation + telemetry analysis only (Steps 01-04)
make sim

# Run supplemental integrated RTL + behavioral AFE/ADC functional simulation
make behavioral

# Elaborate synthesizable chip_top & tsl18cio250 chip_pad_top (VCS)
make check-chip-top

# Run UPF 2.1 + cio250 DB checks (VCS -upf, VC LP check_lp -stage upf, DC link+check_upf)
make check-lp

# Open both digital (asic) and abstract analog (analog_afe) blocks in Custom Compiler GUI
make view

# Clean temporary work/logs/OA caches (`clean`) or generated outputs/reports (`clean-all`)
make clean
make clean-all
```
