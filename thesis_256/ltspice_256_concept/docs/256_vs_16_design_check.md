# 256 Design Check Against 16-Sensor Concept

Correction: the 256-sensor concept should not be described as a direct instantiation of the old 16-sensor project.

Better wording:

```text
The 256-sensor design is a separate standalone architecture that keeps the same scan/selection concept from the 16-sensor design, but generalizes it to four operating modes.
```

## Four Modes In The 256 RTL

From `designs/Thesis_256/design/asic_256.v`:

- Mode 0: 16 active lanes, each scanning 16 sensors.
- Mode 1: 8 active lanes, each scanning 32 sensors.
- Mode 2: 4 active lanes, each scanning 64 sensors.
- Mode 3: 2 active lanes, each scanning 128 sensors.

This is conceptually related to the 16-sensor idea because it still uses:

- lane-based scan control,
- one-hot sensor selection,
- mode-dependent grouping,
- inactive lane masking,
- ADC/AFE observability per active scan lane.

But it is not correct to draw it as sixteen child instances of the old 16-sensor project.

The corrected LTspice circuit file is:

```text
../schematics/asic_256_analog_circuit.asc
```

That file draws the 256 design with primitive LTspice parts: sensor sources,
mux switches, mode-routing switches, AFE stages, and ADC outputs. The older
`asic_256_mode_concept.asc` file is only a compact equation/probe view.
