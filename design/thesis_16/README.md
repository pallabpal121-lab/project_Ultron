# Thesis 16 Design

This project contains the original 16-sensor ASIC thesis design.

## Subprojects

| Folder | Purpose |
| --- | --- |
| `digital/` | Vivado project, RTL, UVM archive, ASIC-flow files, constraints, and verification material. |
| `analog/` | LTspice pressure/temperature schematics, analog symbols/models, and original sensor data. |
| `mixed_signal/` | Mixed-signal flow, wrappers, connector scripts, generated ADC/control data, and cosimulation reports. |

## Main Files

Original 16-sensor LTspice pressure and temperature schematics:

```text
analog/ltspice/schematics/asic_pressure.asc
analog/ltspice/schematics/asic_temperature.asc
```

Main 16-sensor digital areas:

```text
digital/vivado_archive_2026/
digital/rtl_uvm_archive/
```

Mixed-signal connector and wrapper work:

```text
mixed_signal/flow_archive_2026/
mixed_signal/simulation_archive/
```

Thesis PDFs, PPT files, images, and submission documents are outside this design tree in:

```text
../../documents/thesis_16/
```
