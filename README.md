# Project Ultron Thesis Design Repository

This repository is organized into two thesis groups so the GitHub view is easy to understand.

## Top-Level Groups

| Folder | Purpose |
| --- | --- |
| `thesis_16/` | Original 16-sensor thesis archive: Vivado/RTL, LTspice pressure and temperature circuits, mixed-signal flow, final documents, and supporting references. |
| `thesis_256/` | Scaled 256-sensor work: 128-sensor LTspice half circuits, standalone 256-sensor LTspice concept, 256 RTL/UVM archive, and 256 mixed-signal simulation files. |

## Start Here

For the original 16-sensor work, open:

```text
thesis_16/README.md
```

For the 256-sensor work, open:

```text
thesis_256/README.md
```

The two current LTspice half-circuit schematics are:

```text
thesis_256/ltspice_128_half_circuits/asic_128_pressure_half.asc
thesis_256/ltspice_128_half_circuits/asic_128_temperature_half.asc
```

These are separate pressure-only and temperature-only analog files. They are the 128-sensor base circuits intended to be duplicated later for the full 256-sensor system.

## Generated Output Policy

LTspice and simulation outputs such as `.raw`, `.log`, `.net`, and local `simulation_outputs_local/` folders are ignored by Git. Keep source schematics, scripts, PWL input data, reports, and documentation in Git; regenerate waveform outputs locally when needed.
