# Project Ultron Thesis Repository

This repository is organized around three top-level areas:

| Folder | Purpose |
| --- | --- |
| `design/` | Actual engineering design files, separated by thesis project and then by digital, analog, and mixed-signal work. |
| `documents/` | Thesis, IEEE paper, PPT, PDF, images, submission files, and other project deliverables. |
| `tools/` | EDA references, helper scripts, behavioral-model guides, and old build indexes that should stay outside the main design tree. |

## Design Map

```text
design/
  thesis_16/
    digital/
    analog/
    mixed_signal/
  thesis_256/
    digital/
    analog/
    mixed_signal/
```

Use `design/thesis_16` for the original 16-sensor thesis design.

Use `design/thesis_256` for the 256-sensor scale-up and the current 128-sensor half-circuit analog work.

## Current LTspice Files

Open these for the validated 128-sensor base circuit:

```text
design/thesis_256/analog/ltspice_128_half_circuits/asic_128_pressure_half.asc
design/thesis_256/analog/ltspice_128_half_circuits/asic_128_temperature_half.asc
```

Open this for the standalone 256-sensor concept:

```text
design/thesis_256/analog/ltspice_256_concept/schematics/asic_256_analog_circuit.asc
```

## Document Map

```text
documents/thesis_16/
documents/thesis_256/
```

The document tree is kept for required project deliverables only: final PDFs, paper/PPT material, thesis source, reference PDFs, images, and submission files.

## Generated Output Policy

LTspice and simulator outputs such as `.raw`, `.log`, `.net`, `.wdb`, `.pb`, `.jou`, `xsim.dir/`, `*_obj_dir/`, and `simulation_outputs_local/` are ignored by Git. Regenerate those locally when needed.
