# Thesis 256 Design

This project contains the 256-sensor scale-up work.

## Subprojects

| Folder | Purpose |
| --- | --- |
| `digital/` | 256-sensor RTL/UVM archive, constraints, and digital verification files. |
| `analog/` | Current 128-sensor pressure/temperature LTspice half circuits plus the standalone 256-sensor concept schematic. |
| `mixed_signal/` | 256-sensor mixed-signal simulation files, generated circuits, wrappers, and cosimulation support. |

## Main LTspice Files

Validated 128-sensor half circuits:

```text
analog/ltspice_128_half_circuits/asic_128_pressure_half.asc
analog/ltspice_128_half_circuits/asic_128_temperature_half.asc
```

Standalone 256-sensor concept:

```text
analog/ltspice_256_concept/schematics/asic_256_analog_circuit.asc
```

## Concept

The 128-sensor half circuit is the base block. After pressure and temperature behavior are verified, another 128-sensor copy can be added to complete the full 256-sensor architecture.

The mode-select concept is:

```text
Mode 0: 16-slot scan group
Mode 1: 32-slot scan group
Mode 2: 64-slot scan group
Mode 3: 128-slot scan group
```

Project documents and notes that are not design source files belong in:

```text
../../documents/thesis_256/
```
