# LTspice 128-Sensor Half Circuits

This folder contains the current 128-sensor analog half circuits for the scaled 256-sensor thesis design.

## Primary Schematics

Open these in LTspice:

```text
asic_128_pressure_half.asc
asic_128_temperature_half.asc
```

`asic_128_pressure_half.asc` uses pressure PWL sensor data only.

`asic_128_temperature_half.asc` uses temperature PWL sensor data only.

These two files are the important analog files. A full 256-sensor version can be built later by duplicating the validated 128-sensor half and connecting the second 128-sensor data set.

## Reference And Generated Files

| File | Purpose |
| --- | --- |
| `reference_original_128_half_draft.asc` | Original user-drawn 128-sensor draft before the automatic wiring and cleanup pass. |
| `asic_128_generated_base.asc` | Generated intermediate schematic after NMOS, mode-control, sensor-input, and ADC labels are connected. Use the pressure or temperature file for real analysis. |
| `flash_adc_12bit.asy` / `flash_adc_12bit.sub` | Local LTspice ADC symbol and behavioral ADC subcircuit. |
| `UniversalOpAmp1.lib` | LTspice op-amp model used by the schematic. |

## Data And Control Includes

| Folder or File | Purpose |
| --- | --- |
| `03_sensor_data/pressure_128/` | Pressure PWL input files and `pressure_128_sources.cir`. |
| `03_sensor_data/temperature_128/` | Temperature PWL input files and `temperature_128_sources.cir`. |
| `04_mixed_signal_flow/generated/control_128_mode/` | 128 select-line PWL files and `select_128_sources.cir`. |

The pressure and temperature schematics hide the large VIN/VSEL source banks by using `.include` files. This keeps the LTspice page readable while preserving all 128 sensor inputs and select controls.

## Scripts

| Script | Purpose |
| --- | --- |
| `build_128_base_schematic.py` | Builds `asic_128_generated_base.asc` from the original draft and generates the 128 select-control PWL files. |
| `generate_128_pressure_temperature_schematics.py` | Generates the pressure and temperature LTspice variants from the base schematic and CSV sensor data. |
| `verify_128_select_control.py` | Checks that the 128 select lines and mode-control signals match the expected mode schedule. |

## Expected Select-Control Concept

```text
Mode 0: t1 = s0,s16,s32,s48,s64,s80,s96,s112; repeats after 16 slots
Mode 1: t1 = s0,s32,s64,s96; repeats after 32 slots
Mode 2: t1 = s0,s64; repeats after 64 slots
Mode 3: t1 = s0; repeats after 128 slots
```

The latest select-control verification report is:

```text
select_control_128_report.txt
```

The latest analog simulation report is:

```text
simulation_report_128_pressure_temperature.txt
```

LTspice `.raw`, `.log`, and `.net` files are local simulation outputs and are intentionally ignored by Git.
