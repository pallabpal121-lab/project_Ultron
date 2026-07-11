# Thesis Update Text

This document provides replacement and additional text blocks for the M.Tech thesis titled “Design of Reconfigurable Artificial Skin for Prosthesis” to reflect the verified 256-sensor functional simulation results.

---

## 1. Abstract Update

### Original / Previous Version
> "...The design was physically validated on an FPGA for a 16-sensor configuration. Preliminary evidence at a wrapper-level verifies 256-bit sensor selection, but a full multi-mode functional scan of the 256-sensor grouping has not been verified."

### Replacement Version
> "...The design was physically validated on a prototype FPGA for a 16-sensor configuration. Furthermore, to validate scalability to larger sensor arrays, the proposed 256-sensor channel-grouping controller was functionally verified at the register-transfer level (RTL) for all four configurations (16×16, 8×32, 4×64, and 2×128) using an open-source Linux-based simulation flow (Icarus Verilog and GTKWave). The simulation results confirm complete 256/256 sensor scan coverage in all modes with correct channel masking, safe-state outputs under reset, and glitch-free freeze behavior."

---

## 2. Chapter 4: 256-Sensor Architecture Section

### Insert/Replacement Text
> "### 4.X Scalability: 256-Sensor Controller Architecture
> 
> To accommodate large-area artificial skin patches, the reconfigurable controller architecture is designed to scale up to 256 sensors. The design implements four discrete channel-grouping configurations:
> 1. **M0 (16×16):** 16 active clock/data lanes, each scanning 16 sensor nodes.
> 2. **M1 (8×32):** 8 active clock/data lanes, each scanning 32 sensor nodes.
> 3. **M2 (4×64):** 4 active clock/data lanes, each scanning 64 sensor nodes.
> 4. **M3 (2×128):** 2 active clock/data lanes, each scanning 128 sensor nodes.
> 
> The architecture consists of three main modules:
> - **Clock Lane Controller:** Manages frequency division tap configuration and clock gating. In active modes where some lanes are disabled, the controller gates the clock lines of the inactive channels to zero, minimizing dynamic power consumption.
> - **Reconfigurable Sensor Array Scanner:** Instantiates the scan counters. Depending on the mode, the counters scale their bit-widths dynamically: a 4-bit counter is used for Mode 0, 5-bit for Mode 1, 6-bit for Mode 2, and 7-bit for Mode 3. 
> - **Actuator Control Block:** Gathers sensor updates and updates fixed actuator PWM duty cycles. Activates only the actuators corresponding to the active sensor banks, while forcing all inactive actuators combinationally to 0."

---

## 3. Chapter 5: 256-Sensor Simulation Results Section

### Insert/Replacement Text
> "### 5.X Functional Simulation of 256-Sensor Configurations
> 
> The proposed 256-sensor controller was simulated at the RTL level using Icarus Verilog under a Linux-based open-source flow. A self-checking testbench was constructed to verify all configurations (M0, M1, M2, and M3). 
> 
> The verification program confirmed:
> 1. **Full Scan Coverage:** Running the simulator for sufficient cycles verified that all 256 individual sensor select lines were successfully asserted in each mode, yielding 256/256 coverage.
> 2. **One-Hot Coding:** The address counters and decoders successfully asserted exactly one sensor select bit at a time per active lane, preventing cross-talk or parallel bus collisions.
> 3. **Masking Correctness:** Inactive lanes had their clock signals safely gated, and inactive actuators (based on bank selection) were forced to zero.
> 4. **Control Protocol Integrity:** Lane configurations and mode updates were write-protected, updating only on valid write enable assertions.
> 5. **Freeze State Verification:** Asserting the freeze input successfully paused the scanning sequence, holding current sensor select values stable and setting all PWM outputs to zero."

---

## 4. Table 5.7: 256-Sensor Verification Summary

| Configuration | Active Channels | Active Sensors/Channel | Observed Coverage | Total Checks | Simulation Status | Flow Type |
|---|---|---|---|---|---|---|
| **M0 (16×16)** | 16 | 16 | 256 / 256 (100.0%) | 358 | **PASS** | Open-source Linux RTL Flow |
| **M1 (8×32)** | 8 | 32 | 256 / 256 (100.0%) | 360 | **PASS** | Open-source Linux RTL Flow |
| **M2 (4×64)** | 4 | 64 | 256 / 256 (100.0%) | 382 | **PASS** | Open-source Linux RTL Flow |
| **M3 (2×128)** | 2 | 128 | 256 / 256 (100.0%) | 386 | **PASS** | Open-source Linux RTL Flow |

---

## 5. Chapter 7: Conclusion and Future Work

### Original / Previous Version
> "...In the future, the 256-sensor system should be fully simulated and verified under all four operational modes, as current results are only wrapper-level."

### Replacement Version
> "...The reconfigurable artificial skin controller was successfully scaled and verified. While the 16-sensor prototype was physically validated on an FPGA, the 256-sensor expansion was successfully verified via open-source Linux-based RTL functional simulation. All four grouping modes (M0-M3) achieved 100% sensor scan coverage with correct clock and output gating. 
> 
> Future work includes executing the physical synthesis and place-and-route layout design flow for the 256-sensor controller on a standard cell library (e.g., SkyWater 130nm) to conduct routed gate-level simulation (GLS), post-layout timing closure, and real switching activity-based power comparison."
