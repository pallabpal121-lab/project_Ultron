# Baseline Simulation Findings

This report outlines the results of running the baseline 256-sensor simulation flow prior to making any updates.

## Simulation Details

- **Command Run:** `make sim`
- **Simulator Used:** Icarus Verilog (`iverilog` version 12.0 and `vvp` version 12.0) inside the `iic-osic-tools` Docker container
- **RTL Files Compiled:** `rtl/asic_256.v`
- **Testbench Used:** `dv/testbenches/asic_256_tb.v`
- **Simulation Status:** **PASS** (Zero errors reported by the self-checking testbench)

## Checked Modes and Features

The baseline testbench successfully exercised the following components and operational behaviors:
1. **Clock & Reset Sanity:** Verified period compliance for master clock (50 us) and PWM clock (100 ns). Tested reset assertion and release.
2. **Configuration Protocol:** Checked that frequency divider tap updates (`f_sel`) and mode selection updates (`mode_in`) only register when write enables (`cfg_wr` and `mode_wr`) are asserted.
3. **f_sel Timing:** Verified that data updates match the expected cycle frequency division for `f_sel` values 0 to 3.
4. **Data Stability:** Asserted that `digital_data` changes only when `data_valid` is high.
5. **Mode Masks:** Confirmed that active channels match the expected one-hot bitmasks for modes M0, M1, M2, M3.
6. **Freeze Behavior:** Verified that all PWM outputs are held to 0 when `freeze` is asserted and that sensor scanning is paused.
7. **PWM Duty Correctness:** Checked PWM duty cycle matching for Mode 0 using a fixed duty cycle test pattern.
8. **Sensor Scanning:** Confirmed active channel counts for each mode.

## Evidence Evaluation and Gaps

While the baseline simulation compiles the full parameterized 256-sensor RTL and passes all checks, the evidence remains **wrapper-level/incomplete** with respect to full-mode sensor scanning verification. Specifically:
- **No Individual Sensor Coverage Tracking:** The testbench only verifies that some sensor activity occurs (`sensor_activity_seen = 1'b1`) and checks the active channel hotcount for a few cycles (4 samples per mode).
- **Incomplete Scan Cycle Duration:** The testbench does not run the simulation long enough in each mode to allow a complete sweep of all 256 sensors (M0 needs at least 16 scan cycles, M1 needs 32, M2 needs 64, and M3 needs 128).
- **No Coverage Reporting:** There is no automatic reporting of individual sensor coverage (e.g., `M0_COVERAGE: 256/256`).

Therefore, updating the testbench to perform a full scan sequence and log individual sensor coverage is required to provide complete functional verification evidence.
