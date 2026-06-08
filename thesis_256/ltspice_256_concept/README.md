# 256-Sensor LTspice Concept

Open this real LTspice circuit schematic first:

```text
schematics/asic_256_analog_circuit.asc
```

This is separate from the 16-sensor project. It uses the same scan/selection idea, but it does not instantiate a 16-sensor child block.

The schematic contains actual LTspice primitives:

```text
256 sensor voltage sources
256 first-stage mux switches
64 mode-routing switches
16 AFE gain/output stages
16 behavioral 12-bit ADC symbols
```

## What This Shows

The 256-sensor design is viewed as one standalone 256-channel scan system with four modes:

```text
Mode 0: 16 active lanes x 16 sensors/lane  = 256 sensors
Mode 1:  8 active lanes x 32 sensors/lane  = 256 sensors
Mode 2:  4 active lanes x 64 sensors/lane  = 256 sensors
Mode 3:  2 active lanes x 128 sensors/lane = 256 sensors
```

The schematic exposes behavioral observability nodes:

```text
Lxx_IDX  = selected global sensor number, 0 to 255, or -1 for inactive lane
Lxx_AFE  = selected analog sensor voltage after the conceptual scan mux
Lxx_CODE = behavioral 12-bit ADC code
MODE     = mode voltage: 0, 1, 2, 3
```

Useful nodes to plot:

```text
V(MODE)
V(L00_MUX)
V(L00_AFE_IN)
V(L00_AFE_OUT)
V(L00_CODE)
V(L08_AFE_IN)
V(L08_CODE)
V(L15_AFE_IN)
V(L15_CODE)
V(SEL000)
V(SEL128)
```

The 256 select and mode-control equations are in:

```text
schematics/asic_256_select_controls.inc
```

The older simplified concept-only view is:

```text
schematics/asic_256_mode_concept.inc
schematics/asic_256_mode_concept.asc
```

Use that only for debugging mode equations; it is not the visual circuit.

## Reference Only

These are copied only as visual references for the old 16-sensor pressure/temperature AFE circuit style:

```text
schematics/reference_pressure_8ch_detail.asc
schematics/reference_temperature_8ch_detail.asc
```

They are not instantiated by the 256 concept schematic.
