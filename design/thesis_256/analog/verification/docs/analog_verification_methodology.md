# Analog Front-End Verification Methodology
**Location**: `verification/docs/`

This document details the spec-driven verification methodology implemented for the 256-sensor analog front-end (AFE) and mixed-signal system.

---

## 1. Why Visual Waveform Inspection is Insufficient
In academic or simple hobbyist workflows, designers verify analog circuits by opening a waveform viewer, scrolling to transient pulses, and visually checking that "things look okay." For complex multi-channel systems, this approach is error-prone and non-scalable:
* **Human Oversight**: A designer cannot manually verify $256$ different sensor input-to-output channel responses over multiple microseconds of switching transient data. Minor settling glitches or one-hot overlaps of few nanoseconds will go completely unnoticed.
* **Non-Repeatable**: If a transistor parameter, feedback resistor, or digital control counter changes, all waveforms must be manually reviewed again.
* **Spec Compliance**: Quantifying exact margins like "settling to within 1.0% in 2us" or "DNL error within 1 LSB" cannot be done by sight.

---

## 2. Automated Spec-Driven Verification
To align this project with industry IC design practices, we decouple simulation execution from results analysis using an **Automated Spec-Driven Verification Framework**:

```mermaid
graph TD
    GoldenSpecs[Golden Specs YAML] --> Checkers[Python Checkers]
    SimCIR[Simulation Netlist] --> SPICE[ngspice / LTspice]
    SPICE --> RawData[Raw Binary Waveforms]
    RawData --> Checkers
    Checkers --> PassFail[PASS/FAIL Report Cards]
```

1. **Central Specs Repository**: System tolerances (voltage levels, logic thresholds, AFE tracking gains, max power budgets, settling targets) are stored in [analog_specs.yaml](file:///home/pallab-pal/eda/design/thesis_256/analog/verification/specs/analog_specs.yaml).
2. **Binary SPICE Waveform Parsing**: Custom parser scripts read the raw simulation datasets directly in binary double-precision format.
3. **Dynamic Parameter Checks**: Algorithms compute values at each time point, checking bounds against specifications.
4. **Summary Report Card**: Generates clean reports logging failing signals, exact timestamps, and errors.

---

## 3. Implemented Checkers & Algorithms
* **verify_onehot_select.py**: Evaluates every time step, flagging if more than one gate select is active (`> 1.2V`) in a channel group, which causes signal short-circuits.
* **verify_mode_control.py**: Measures channel activity windows, checking that Mode 0/1/2/3 activates exactly 16/8/4/2 lanes respectively.
* **verify_mux_output.py**: Checks that output tracking error $V_{\text{mux}} - V_{\text{sensor}}$ is within $50\text{mV}$.
* **verify_afe_gain_settling.py**: Calculates tracking gains ($1.82$ and $5.30$) and measures the time it takes the op-amp output to settle within a $1\%$ error band post-switching.
* **verify_adc_codes.py**: Decodes the quantizer outputs to check monotonicity and verify LSB error limits.
* **verify_power_modes.py**: Monitors dynamic power profiles per mode to confirm active op-amp power reduction.

---

## 4. Industry Verification Limitations & Tapeout Readiness
While this behavioral verification framework is a major step forward, true **tapeout-grade silicon verification** requires:
1. **PDK Device Simulation**: Sweeping physical PVT corners on CMOS transistor models (rather than behavioral macro-models).
2. **Parasitic Extraction (PEX)**: Running simulations on post-layout netlists including layout parasitic capacitances and resistances.
3. **Electrostatic Discharge (ESD) & Latchup**: Simulation of ESD protection clamps and guard rings.
4. **Electromigration & IR Drop**: Verifying that supply routing lines do not experience metal electromigration or excessive voltage drop under maximum peak currents.
