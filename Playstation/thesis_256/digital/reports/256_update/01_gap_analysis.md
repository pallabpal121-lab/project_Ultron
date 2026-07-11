# Gap Analysis Report - 256-Sensor Controller RTL

This report analyzes the RTL architecture of the 256-sensor reconfigurable controller in `rtl/asic_256.v` to determine if it meets the requirements for a complete 4-mode 256-sensor system.

## RTL Verification Checklist

### 1. Multi-Mode Support
- [x] **16×16 Mode (M0):** Implemented in `reconfigurable_sensor_system_256` under generating block `G0`. Uses 16 channels, each scanning 16 sensors.
- [x] **8×32 Mode (M1):** Implemented in block `G1`. Uses 8 channels, each scanning 32 sensors.
- [x] **4×64 Mode (M2):** Implemented in block `G2`. Uses 4 channels, each scanning 64 sensors.
- [x] **2×128 Mode (M3):** Implemented in block `G3`. Uses 2 channels, each scanning 128 sensors.

### 2. Channel Address Counter Widths
Each mode instantiates `addr_counter` with the exact required width and count threshold parameters:
- [x] **M0 (16-sensor channel):** Instantiates counters with `WIDTH = W0 = 4` and `MAX_COUNT = S0 - 1 = 15`. This is a **4-bit counter**.
- [x] **M1 (32-sensor channel):** Instantiates counters with `WIDTH = W1 = 5` and `MAX_COUNT = S1 - 1 = 31`. This is a **5-bit counter**.
- [x] **M2 (64-sensor channel):** Instantiates counters with `WIDTH = W2 = 6` and `MAX_COUNT = S2 - 1 = 63`. This is a **6-bit counter**.
- [x] **M3 (128-sensor channel):** Instantiates counters with `WIDTH = W3 = 7` and `MAX_COUNT = S3 - 1 = 127`. This is a **7-bit counter**.

### 3. Operational Logic & Safety
- [x] **Mode Control:** Integrated via a 2-bit state register `mode_out` in `controller`, driven by the host interface (`mode_in`, `mode_wr`).
- [x] **Inactive Channel Masking:** 
  - **Clock Gating:** Inactive channels have their clocks gated to 0 in the `CLK_GATE` generate block of `controller`.
  - **Actuator Masking:** In `reconfigurable_signal_fixed_actuators_256`, the `actuator_active_mask` combinational block enforces that inactive actuators/channels output a steady 0.
- [x] **One-Hot Selection:** The `addr_counter` uses a parameterized decoder (`sensor_sel <= 1'b1 << cnt`) to guarantee that exactly one sensor select line is active (hot) at a time within any active channel.
- [x] **Reset-Safe Outputs:** Upon assertion of `rst`, all counters are reset to 0, and the outputs of the address counters are combinationally gated to `0`. Both `sensor_sel` and `pwm_out` are forced to 0.
- [x] **Freeze & Mode-Change Behavior:**
  - **Freeze:** Gates all lane clocks to 0 in the controller, freezing the counter state registers to hold stable outputs.
  - **Mode Change:** Safe, as the address counters for the target mode are instantiated independently and reset cleanly on mode transitions (all inactive counters output 0).

## Classification of Current RTL

Based on detailed source inspection, the current RTL (`rtl/asic_256.v`) is classified as:

**3. A complete 4-mode 256-sensor controller.**

The design is fully parameterized, uses the correct counter widths for all configurations, and has complete mapping logic for 256 physical sensor lines. The only gap lies in the testbench verification coverage evidence, which will be addressed in the next step. No modifications to the RTL source file are required.
