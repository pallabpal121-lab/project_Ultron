# Thesis 2026 Project Archive

This folder is a clean backup/archive of the important files for the 16-sensor mixed-signal ASIC project.

## Folder Map

- `01_vivado/`
  - Vivado project file, RTL source, and simulation testbench.
  - Main RTL: `01_vivado/asic.v`
  - Main testbench: `01_vivado/simulation_sources/tb_asic.v`

- `02_ltspice/`
  - LTspice schematics, simulation raw/log outputs, and required custom symbols/models.
  - Pressure schematic: `02_ltspice/schematics/asic_pressure.asc`
  - Temperature schematic: `02_ltspice/schematics/asic_temperature.asc`
  - Flash ADC symbol/model: `02_ltspice/symbols_and_models/flash_adc_12bit.asy` and `.sub`

- `03_sensor_data/`
  - Sensor input files.
  - Pressure files: `p1.txt` through `p8.txt`
  - Temperature files: `t1.txt` through `t8.txt`
  - `all_original/` keeps the original folder contents together.

- `04_mixed_signal_flow/`
  - Automated Vivado-to-LTspice-to-Vivado file-based mixed-signal flow.
  - Run script: `run_mixed_signal_flow.ps1`
  - Main Python automation: `scripts/run_mixed_signal_flow.py`

- `05_behavioral_models_and_docs/`
  - Earlier behavioral models, SystemVerilog wrappers, testbenches, notes, guides, and debug artifacts.

- `06_generated_reports/`
  - Final ADC samples, Vivado memory file, PWM output, summary report, and generated PWL control files.

- `07_reference_documents/`
  - Reference PDFs, original digital DUT text, and thesis-related source text.

- `99_backups/`
  - Backup copies made before edits/repair operations.

## Current Correct Mixed-Signal Behavior

The latest LTspice pressure and temperature schematics include:

- `S_M10`: ideal switch controlled by `MODE_BAR` / `V19`.
- `S_U1_SHUNT`: grounds the U1 input during mode 1.
- Two visible flash ADC blocks per schematic:
  - U2 output ADC
  - U1 output ADC

In mode 1:

- `MODE = 5 V`
- `MODE_BAR = 0 V`
- U2 path carries the 8-sensor selected data
- U1 input/output and U1 ADC code stay near zero

Useful LTspice plots:

```text
V(MODE)
V(MODE_BAR)
V(P_U1_IN)
V(P_U1_OUT)
V(P_U2_OUT)
V(T_U1_IN)
V(T_U1_OUT)
V(T_U2_OUT)
V(P_ADC_U1_CODE)
V(P_ADC_U2_CODE)
V(T_ADC_U1_CODE)
V(T_ADC_U2_CODE)
```

## How To Run The Mixed-Signal Flow

From PowerShell:

```powershell
cd C:\Users\palla\OneDrive\Desktop\Thesis_2026\04_mixed_signal_flow
.\run_mixed_signal_flow.ps1
```

The original working flow is also still at:

```text
C:\thesis\asic_16_sensor_project_6\mixed_signal_flow
```

## Inventory

`MANIFEST.csv` lists every archived file with relative path, size, and timestamp.

## Verification Status

Verified on 2026-05-23:

- Archived mixed-signal automation completed all 6 stages.
- LTspice pressure and temperature schematics ran to 200 us from this archive.
- Vivado control capture and PWM simulations ran from this archive.
- Normal archived `tb_asic` Vivado simulation completed successfully.
- In mode 1, U1 ADC codes are zero while U2 paths continue carrying selected sensor data.
