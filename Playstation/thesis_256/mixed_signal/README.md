# Thesis 256 Mixed-Signal System & Verilog-AMS Simulation Suite

This directory contains the complete closed-loop mixed-signal models, testbenches, and multi-physics sensor integration for the **256-sensor tactile interface ASIC** on **SCL 180nm CMOS**.

---

## 1. Architecture Overview

The system models the closed-loop signal path between the physical environment and the digital ASIC core:
- **Transducer Matrix**:
  - 128 MEMS piezoresistive silicon membrane pressure sensors (Lanes 0 to 7)
  - 128 Substrate PTAT BJT temperature sensors (Lanes 8 to 15)
  - Total: 256 physical sensing sites
- **Analog Front-End (AFE)**:
  - 16 Parallel 16:1 analog transmission-gate multiplexers (`analog_mux_16to1`)
  - 16 AFE instrumentation amplifiers (`afe_opamp`) with 2.0x gain for pressure lanes and 1.0x buffer gain for temperature lanes
- **Digitization & Interface**:
  - 16 Parallel 12-bit SAR ADCs (`sar_adc_12bit`) with synchronous sampling clock and digital bus outputs
  - 128-bit packed data bus (`digital_data[127:0]`) feeding the digital core
- **Digital Core**:
  - `asic_256.v`: Synthesized controller and PWM actuation engine operating across 4 dynamic scanning modes (256, 128, 64, 16 sensors) and driving 16 PWM output lines (`pwm_out[15:0]`).

---

## 2. Directory Structure

```text
mixed_signal/
├── README.md                 # This documentation file
└── verilog_ams/              # Verilog-AMS & Mixed-Signal Workspace
    ├── include/              # Standard disciplines.vams and constants.vams headers
    ├── models/               # Reusable Verilog-A / Verilog-AMS behavioral models
    │   ├── connect_rules.vams       # 1.8V domain E2L and L2E connect rules
    │   ├── mems_pressure_sensor.va  # 4-arm piezoresistive pressure transducer
    │   ├── mems_temperature_sensor.va # PTAT thermal sensor
    │   ├── afe_opamp.va             # Parametric AFE instrumentation amplifier
    │   ├── analog_mux_16to1.va      # 16:1 analog multiplexer
    │   ├── sar_adc_12bit.va         # 12-bit SAR ADC mixed-signal model
    │   └── thesis_256_rnm.sv        # SystemVerilog Real-Number Model (RNM)
    ├── top/                  # Top-level mixed-signal integration
    │   └── thesis_256_ams_top.vams  # Closed-loop AMS top module
    ├── testbench/            # Testbenches
    │   ├── tb_thesis_256_ams.vams   # Full continuous Verilog-AMS testbench
    │   └── tb_thesis_256_mixed_signal.sv # High-speed discrete-event closed-loop testbench
    └── sim/                  # Simulation scripts & Makefiles
        ├── Makefile          # Master mixed-signal Makefile
        ├── cds_ams.lib       # Cadence AMS library mappings
        ├── hdl.var           # Cadence AMS variable bindings
        └── amscontrol.scs    # Analog simulation control directives
```

---

## 3. Quick Start Simulation Commands

Always ensure your EDA environment is active:
```bash
source /home/user17/project_Ultron/source_eda.sh
```

Navigate to the mixed-signal simulation directory:
```bash
cd /home/user17/project_Ultron/Playstation/thesis_256/mixed_signal/verilog_ams/sim
```

### Available Make Targets
- **Validate Tools**:
  ```bash
  make check
  ```
- **Run Full 256-Sensor Mixed-Signal Closed-Loop Simulation (Synopsys VCS)**:
  ```bash
  make sim-mixed
  ```
- **Run Cadence Incisive AMS Designer Simulation**:
  ```bash
  make cadence-ams
  ```
- **Clean Workspace**:
  ```bash
  make clean
  ```
