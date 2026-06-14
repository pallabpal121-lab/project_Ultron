# Analog and Mixed-Signal Verification Audit
**Project**: 256-Sensor AFE System (128 Pressure + 128 Temperature Sensors)  
**Location**: `~/eda/design/thesis_256/`  
**Date**: June 14, 2026

---

## 1. Inventory of Existing Files & Classifications

Here is the classification of files currently residing in the `analog/` and `mixed_signal/` directories:

### A. Design Files (Source / Reference Drawings)
These are the core schematic layouts and subcircuit models defining the analog circuit.
* **[reference_original_128_half_draft.asc](file:///home/pallab-pal/eda/design/thesis_256/analog/reference_original_128_half_draft.asc)** — The reference layout template for the AFE lanes, switch tree, and output logic.
* **[flash_adc_12bit.sub](file:///home/pallab-pal/eda/design/thesis_256/analog/flash_adc_12bit.sub)** & **[flash_adc_12bit.asy](file:///home/pallab-pal/eda/design/thesis_256/analog/flash_adc_12bit.asy)** — Subcircuit and symbol for the behavioral 12-bit Flash ADC.
* **[UniversalOpAmp1.lib](file:///home/pallab-pal/eda/design/thesis_256/analog/UniversalOpAmp1.lib)** — Macromodel library for the behavioral operational amplifiers.
* **[standard.mos](file:///home/pallab-pal/eda/design/thesis_256/analog/standard.mos)** — Spice models for the transistors.

### B. Generated Files (Should not be manually edited)
These files are automatically generated or preprocessed by scripts. Any manual changes will be overwritten.
* **[asic_128_generated_base.asc](file:///home/pallab-pal/eda/design/thesis_256/analog/asic_128_generated_base.asc)** — Reconstructed baseline schematic.
* **[asic_128_pressure_half.asc](file:///home/pallab-pal/eda/design/thesis_256/analog/asic_128_pressure_half.asc)** — Schematic for the 128-sensor pressure half-circuit.
* **[asic_128_temperature_half.asc](file:///home/pallab-pal/eda/design/thesis_256/analog/asic_128_temperature_half.asc)** — Schematic for the 128-sensor temperature half-circuit.
* **[sensor_data/](file:///home/pallab-pal/eda/design/thesis_256/analog/sensor_data)** — Renamed sensor directory containing 128 scaled stimulus files (`p000.txt`–`p127.txt` and `t000.txt`–`t127.txt`).
* **[mixed_signal/mixed_signal_flow/generated/control_128_mode/](file:///home/pallab-pal/eda/design/thesis_256/mixed_signal/mixed_signal_flow/generated/control_128_mode)** — The generated digital scan select stimulus files (`sel000.txt`–`sel127.txt` and `select_128_sources.cir`).
* **[mixed_signal/simulation_archive/asic_combined_mixed_256.cir](file:///home/pallab-pal/eda/design/thesis_256/mixed_signal/simulation_archive/asic_combined_mixed_256.cir)** — Top-level mixed-signal SPICE netlist.
* **[mixed_signal/simulation_archive/asic_combined_mixed_256_inlined.cir](file:///home/pallab-pal/eda/design/thesis_256/mixed_signal/simulation_archive/asic_combined_mixed_256_inlined.cir)** — Preprocessed mixed-signal SPICE netlist with inlined PWL stimulus data.
* **[mixed_signal/simulation_archive/analog_diag_256.cir](file:///home/pallab-pal/eda/design/thesis_256/mixed_signal/simulation_archive/analog_diag_256.cir)** — Standalone analog diagnostic netlist.

### C. Generator / Preprocessing Scripts (Verification / Design Flow Helpers)
* **[build_128_base_schematic.py](file:///home/pallab-pal/eda/design/thesis_256/analog/build_128_base_schematic.py)** — Rebuilds base schematic and mode select PWL definitions.
* **[generate_128_pressure_temperature_schematics.py](file:///home/pallab-pal/eda/design/thesis_256/analog/generate_128_pressure_temperature_schematics.py)** — Generates final variant schematics.
* **[mixed_signal/simulation_archive/gen_final_256.py](file:///home/pallab-pal/eda/design/thesis_256/mixed_signal/simulation_archive/gen_final_256.py)** — Generates top-level 256-sensor simulation SPICE netlist.
* **[mixed_signal/simulation_archive/gen_diag_256.py](file:///home/pallab-pal/eda/design/thesis_256/mixed_signal/simulation_archive/gen_diag_256.py)** — Generates diagnostic simulation netlist.
* **[mixed_signal/simulation_archive/preprocess.py](file:///home/pallab-pal/eda/design/thesis_256/mixed_signal/simulation_archive/preprocess.py)** — Inlines sensor PWL files.
* **[mixed_signal/simulation_archive/build_cosim.py](file:///home/pallab-pal/eda/design/thesis_256/mixed_signal/simulation_archive/build_cosim.py)** — Compiles the Verilator mixed-signal cosim wrapper library.

### D. Ad-Hoc Verification Scripts (To be replaced/extended)
* **[verify_128_select_control.py](file:///home/pallab-pal/eda/design/thesis_256/analog/verify_128_select_control.py)** — Simple check of digital control capture timings against constraints.
* **[mixed_signal/simulation_archive/analyze_combined_256.py](file:///home/pallab-pal/eda/design/thesis_256/mixed_signal/simulation_archive/analyze_combined_256.py)** — Custom post-layout power and transient parsing report.

---

## 2. Identified Verification Gaps

| Verification Metric | Existing Check | Gap Severity | Description |
|---|---|---|---|
| **Mux One-Hot Selection** | Ad-hoc Python script checking control CSV only | **High** | No direct check on raw SPICE simulation node waveforms to guarantee zero overlap under dynamic switching. |
| **Mode-Based Activation** | None | **High** | No checker verifying that only $16/8/4/2$ lanes are active dynamically based on `mode_0` and `mode_1` signals. |
| **Mux Output Correctness** | None | **High** | No automated validation checking if the voltage at AFE inputs matches selected sensor stimulus within specification limits. |
| **AFE Gain & Settling** | Visual inspection of wave files | **Critical** | Dynamic settling time, GBW, tracking error, and loop stability of active channels are not measured or logged automatically. |
| **ADC Behavioral Code** | Visual inspection of outputs | **Medium** | No verification checking that the output ADC bits correspond exactly to $V_{\text{out}}/V_{\text{ref}}$ (quantization and threshold checks). |
| **Power Per Mode** | Simple printout in report | **Medium** | Lacks spec-based pass/fail comparison, and power reduction ratios (from disabling inactive channels) are not verified. |
| **PVT / Corner Testing** | None | **Critical** | Lacks systematic sweeps over process, temperature, and supply voltage variations. |
| **Monte Carlo / Mismatch** | None | **Critical** | Lacks checks on offsets, mismatch-induced gain error, and switch $R_{\text{on}}$ variance. |
| **Unified Regression Flow** | None | **Medium** | No single script triggers simulations, parses raw waveforms, executes checks, and generates a pass/fail sheet. |

---

## 3. Recommended Verification Plan & Framework

To bring this project up to an industry-standard level, a spec-driven, automated verification workspace will be constructed.

### A. Folder Architecture (`verification/`)
* `specs/` — Holds the golden contract (spec sheet YAML) containing all numeric limits.
* `testbenches/` — Contains clean top-level test circuits for SPICE.
* `scripts/` — Home for the Python raw SPICE output parser and metric calculators.
* `reports/` — PASS/FAIL metrics sheets and simulation reports.
* `waves/` — Verification diagnostic plots.
* `regression/` — Scripting to automate runs of all checks.
* `corners/` — Files for swept behavioral corner verification.
* `monte_carlo/` — Files for behavioral Monte Carlo mismatch simulations.
* `docs/` — Structured documentation explaining verification methodologies.

### B. Proposed Implementation Flow
1. **Spec Extraction**: Write a YAML specification sheet mapping out all operational tolerances.
2. **Build SPICE Checkers**: Write Python modules to parse raw `.raw` simulation databases using `numpy` / standard parser libraries, verifying specs automatically.
3. **Establish Testbenches**: Standardize separate SPICE testbenches for each verification target.
4. **Develop Corners and Monte Carlo Sweeps**: Program sweeps of model parameters (offset, supply voltage, switch Ron) in Python/SPICE.
5. **Run Unified Regression**: Bundle all simulations and checks under a single shell/python controller.
