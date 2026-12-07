# Thesis 16 Analog Front-End (AFE) Characterization

Numbered Synopsys HSPICE characterization suite, LTspice reference schematics/models, and 16-sensor input datasets for the SCL 180nm high-voltage (`VDDA = 3.3 V`, `nhv` / `phv` / `res2t`) analog front-end.

## Numbered Industry Flow Structure

| Step | Folder | Runner Script / Make Target | Purpose |
| --- | --- | --- | --- |
| `00` | `00_sensor_data/`, `00_schematics_ltspice/` | — | Pressure (`p1..p8.txt`) & temperature (`t1..t8.txt`) stimuli plus LTspice system reference schematics (`asic_pressure.asc`, `asic_temperature.asc`) and behavioral ADC macro models. |
| `01` | `01_opamp_ac/` | `01_run_opamp_ac.sh` (`make opamp-ac`) | Nominal Op-Amp Middlebrook open-loop AC characterization (`TT`, `3.3 V`, `25 C`). |
| `02` | `02_opamp_temp_sweep/` | `02_run_opamp_temp_sweep.sh` (`make opamp-temp`) | Op-Amp open-loop gain, GBW, and phase margin across temperature (`-40 C` to `+125 C`). |
| `03` | `03_opamp_pvt/` | `03_run_opamp_pvt.sh` (`make opamp-pvt`) | Multi-corner `.alter` sweep across `TT_3V3_25C`, `SS_3V0_125C`, and `FF_3V6_M40C`. |
| `04` | `04_afe_pressure/` | `04_run_afe_pressure.sh` (`make afe-pressure`) | Dual-channel Pressure AFE conditioning stage (`2.0x` gain) + 12-bit ADC response (`VREF = 3.3 V`). |
| `05` | `05_afe_temperature_mux/` | `05_run_afe_temperature_mux.sh` (`make afe-temp`) | Full 8-to-2 Temperature MUX + AFE (`10.0x` gain) + Mode 0 / Mode 1 `U1` switch isolation testbench. |
| `06` | `06_reports/` | `06_generate_summary.sh` (`make report`) | Validates `.lis` logs for zero errors and parses `.ma*`/`.mt*` tables (`06_parse_hspice_reports.py`) into `06_reports/analog_characterization_summary.rpt`. |

## Running the Analog Flow

From `analog/` (after `source ../../source_eda.sh`):

```bash
# Run all numbered characterization steps (Steps 01 through 06)
make all
# or: bash 00_run_entire_flow.sh

# Clean HSPICE simulation workspaces & report
make clean-all
```

*Scope Note*: All analog metrics represent pre-layout transistor-level HSPICE simulation using SCL 180nm PDK device models (`tt_hv`, `ss_hv`, `ff_hv`, `res2t_typ`); custom analog layout and analog PEX extraction are not included.
