# Thesis 16 Mixed-Signal Verification & Full-Chip GDS Integration

Numbered closed-loop digital/analog co-simulation flow and full-chip GDSII integration pipeline for `asic` (`VDD = 1.8 V` digital + `VDDA = 3.3 V` analog).

## Numbered Industry Flow Structure

| Step | Folder | Runner Script / Make Target | Purpose |
| --- | --- | --- | --- |
| `00` | `00_scripts/`, `00_testbenches/` | — | Mixed-signal flow controller (`run_mixed_signal_flow.py`) and Verilog testbenches (`tb_control_capture.v`, `tb_pwm_from_adc.v`). |
| `01` | `01_control_capture/` | `01_run_control_capture.sh` (`make control`) | Synopsys VCS simulation of `digital/00_rtl/asic.v` (`20 MHz` crystal `clk`, accelerated `PRESCALE_DIV=1` for `200 us` window) capturing `sensor_sel[15:0]` & `mode` into `control_trace.csv` and `3.3 V` SPICE PWL waveforms. |
| `02` | `02_adc_interface/` | `02_run_adc_interface.sh` (`make adc`) | Live Synopsys HSPICE co-simulation of SCL 180nm `3.3 V` `nhv`/`phv` 8-to-2 MUX + op-amp AFE driven by Step 01 VCS PWL controls and `p1..p8` / `t1..t8` sensor waveforms (`VREF = 3.3 V`), generating `adc_samples.csv` and `adc_samples.mem`. |
| `03` | `03_pwm_closed_loop/` | `03_run_pwm_closed_loop.sh` (`make pwm`) | Synopsys VCS closed-loop PWM simulation reading `02_adc_interface/adc_samples.mem` and writing `pwm_output.csv`. |
| `04` | `04_analysis/` | `04_run_analysis.sh` (`make analyze`, `make plot`) | Telemetry analysis (`04_analyze_data.py`), optional plotting (`04_plot_waveforms.py`), Markdown `analysis_report.md`, and `mixed_signal_summary.txt`. |
| `05` | `05_chip_gds_integration/` | `05_run_chip_gds_integration.sh` (`make gds`, `make view`) | Merges `digital/12_outputs/asic.gds` (`10000 DBU/um`) + `analog_afe` macro floorplan (`30.0 um` channel gap, N-well guard ring, `M2`/`M3` bridges, dual `TOP_M` rings, bottom PWM pads) into `mixed_signal_top.gds`, verifies all 45 foundry DRC rules via Synopsys `icv`, and launches combined layout viewing in Custom Compiler (`make view`). |

## Running the Mixed-Signal Flow

From `mixed_signal/` (after `source ../../source_eda.sh` and generating `digital/12_outputs/asic.gds`):

```bash
# Run complete Steps 01 through 05 end-to-end
make all
# or: bash 00_run_entire_flow.sh

# Run closed-loop co-simulation + telemetry analysis only (Steps 01-04)
make sim

# Open both digital (asic) and analog (analog_afe) blocks together in Custom Compiler GUI
make view

# Clean temporary work/logs/OA caches (`clean`) or generated outputs/reports (`clean-all`)
make clean
make clean-all
```
