# Thesis 256 Group

This folder contains the scaled 256-sensor work and the current LTspice analog half-circuit files.

## Folder Map

| Folder | What It Contains |
| --- | --- |
| `ltspice_128_half_circuits/` | Current pressure-only and temperature-only 128-sensor LTspice half circuits. This is the main analog work to open and verify first. |
| `ltspice_256_concept/` | Standalone 256-sensor LTspice concept showing the full 256-channel mode-selection idea without instantiating the 16-sensor design as a child block. |
| `rtl_uvm_archive_256/` | 256-sensor RTL/UVM archive and related digital verification files. |
| `mixed_signal_sim_256/` | 256-sensor mixed-signal simulation and generated 256 analog/cosim files. |

## Current LTspice Files To Open

For the 128-sensor base circuit:

```text
ltspice_128_half_circuits/asic_128_pressure_half.asc
ltspice_128_half_circuits/asic_128_temperature_half.asc
```

For the standalone 256-sensor concept:

```text
ltspice_256_concept/schematics/asic_256_analog_circuit.asc
```

## Mode Concept

The 128-sensor half circuit follows this select-control concept:

```text
Mode 0: t1 = s0,s16,s32,s48,s64,s80,s96,s112; repeats after 16 slots
Mode 1: t1 = s0,s32,s64,s96; repeats after 32 slots
Mode 2: t1 = s0,s64; repeats after 64 slots
Mode 3: t1 = s0; repeats after 128 slots
```

For the full 256-sensor system, duplicate the validated 128-sensor half circuit and connect the second half with the matching pressure or temperature data source set.
