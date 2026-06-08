# Thesis 16 Group

This folder contains the original 16-sensor thesis design and supporting material.

## Folder Map

| Folder | What It Contains |
| --- | --- |
| `project_archive_2026/` | Main cleaned 16-sensor archive with final documents, Vivado project files, LTspice pressure/temperature schematics, sensor data, mixed-signal flow, generated reports, and submission material. |
| `rtl_uvm_archive_16/` | Original 16-sensor RTL/UVM design archive from the older `designs/Thesis` folder. |
| `mixed_signal_sim_16/` | Mixed-signal simulation work for the 16-sensor design. |
| `thesis_build_archive/` | Build/report artifacts and supporting files for thesis generation. |
| `supporting_eda_reference/` | Extra EDA reference examples, OpenLane/OpenROAD-style counter flow, Xschem/Verilog cosim examples, scratch helpers, and reference schematics. |

## Important LTspice Files

Open these for the original 16-sensor analog pressure and temperature circuits:

```text
project_archive_2026/02_ltspice/schematics/asic_pressure.asc
project_archive_2026/02_ltspice/schematics/asic_temperature.asc
```

The matching symbols and models are in:

```text
project_archive_2026/02_ltspice/symbols_and_models/
```

## Important Digital Files

The main 16-sensor Vivado/RTL archive starts here:

```text
project_archive_2026/01_vivado/
rtl_uvm_archive_16/
```

Use this group when you want to understand or reproduce the original 16-sensor thesis design.
