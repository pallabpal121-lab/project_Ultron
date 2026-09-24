# ==============================================================================
# Verilog-AMS Modeling Standards & Macro Library
# Standard: IEEE 1800-AMS / Verilog-AMS 2.4
# Target Platforms: Cadence AMS Designer (irun), Spectre & Synopsys VCS-AMS / PrimeSim
# ==============================================================================

This directory provides reusable, technology-independent Verilog-AMS models, connect rules, and header files for mixed-signal IC design on SCL 180nm CMOS.

## Directory Contents
- `include/disciplines.vams` : Standard continuous and discrete discipline declarations.
- `include/constants.vams`   : Physical constants (Boltzmann constant, electron charge, pi).
- `connect_rules.vams`       : 1.8V domain Electrical-to-Logic (E2L) and Logic-to-Electrical (L2E) connect modules.
- `mems_pressure_sensor.va`  : Multi-physics piezoresistive Wheatstone bridge pressure transducer model.
- `mems_temperature_sensor.va`: PTAT BJT thermal sensor model.
- `afe_opamp.va`             : Parametric operational/instrumentation amplifier model with finite gain, GBW, slew rate, and saturation.
- `analog_mux_16to1.va`      : 16:1 analog transmission gate multiplexer with ON-resistance and channel decoding.
- `sar_adc_12bit.va`         : 12-bit SAR ADC with synchronous conversion clock and digital bus outputs.
- `dac_12bit.va`             : 12-bit binary DAC with settling time modeling.

## Best Practices for Commercial Simulators
1. **Discipline Resolution**: Always define explicit disciplines (`electrical` for analog voltages/currents, `logic` for discrete signals).
2. **Dynamic Poles**: Use array variables (`real den[0:1]`) for `laplace_nd` denominator arguments when poles are parameterized.
3. **Clean Port Lists**: Separate port direction declarations (`input`, `output`) from discipline and net type declarations (`electrical`, `wire`, `reg`) for compatibility across older and newer Verilog-A parsers.
