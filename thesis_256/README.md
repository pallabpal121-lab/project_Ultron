# Thesis_256: Ultra-Low-Power Mixed-Signal ADC for 256-Sensor System

**Project:** 256-Sensor Pressure Measurement System  
**Status:** 🟡 Active Development  
**Last Updated:** 2026-06-08

---

## 📋 Project Overview

Thesis_256 is a complete ASIC design for an ultra-low-power analog-to-digital converter (ADC) system intended for integration with 256 pressure sensors. The project includes:

- **Analog Front-End:** Low-noise, low-power ADC topology
- **Digital Backend:** Control logic, readout interface, data conditioning
- **Mixed-Signal Integration:** Complete system-on-chip (SoC) simulation
- **Physical Implementation:** Layout, routing, and post-route verification

---

## 🗂️ Project Structure

```
thesis_256/
├── README.md (this file)
│
├── analog/                          # Analog circuit design
│   ├── README.md                    # Detailed analog guide
│   ├── ltspice_128_half_circuits/   # Validated 128-sensor base
│   │   ├── asic_128_pressure_half.asc
│   │   ├── asic_128_temperature_half.asc
│   │   ├── ltspice_sim_scripts/
│   │   └── simulation_results/
│   │
│   ├── ltspice_256_concept/         # Full 256-sensor concept
│   │   ├── schematics/
│   │   │   └── asic_256_analog_circuit.asc
│   │   ├── sim_scripts/
│   │   └── waveforms/
│   │
│   └── simulation_outputs/          # All sim results (Git-ignored)
│
├── digital/                         # Digital logic & RTL
│   ├── README.md                    # Detailed digital guide
│   ├── rtl_uvm_archive/             # Verilog RTL + UVM tests
│   │   ├── rtl/
│   │   │   ├── adc_controller.v
│   │   │   ├── data_path.v
│   │   │   └── top.v
│   │   ├── tb/
│   │   │   ├── tb_adc_controller.sv
│   │   │   ├── uvm_testbench.sv
│   │   │   └── sequences.sv
│   │   └── Makefile
│   │
│   ├── sim/                         # Simulation outputs
│   │   ├── waveforms/
│   │   └── logs/
│   │
│   └── tb/                          # Additional testbenches
│       └── test_*.v
│
├── mixed_signal/                    # Analog + Digital Co-sim
│   ├── README.md                    # Co-sim setup & usage
│   ├── simulation_archive/
│   │   ├── counter.v                # Example Verilog module
│   │   ├── tb_mixed.cir             # ngspice co-sim testbench
│   │   ├── build_cosim.py           # Build automation script
│   │   ├── Makefile                 # Build & run targets
│   │   └── output.txt               # Simulation results
│   │
│   └── generated_reports/           # Analysis reports
│       ├── power_analysis.txt
│       ├── timing_summary.txt
│       └── mixed_signal_verification.md
│
└── docs/                            # Project documentation
    ├── specifications.md            # Architecture & specs
    ├── implementation_notes.md       # Design decisions
    ├── simulation_guide.md           # How to run sims
    └── results_and_analysis.md       # Measured results
```

---

## 🏗️ Analog Design

### Current Status
- ✅ **128-Sensor Half-Circuit:** Validated with LTSpice simulations
- 🔄 **256-Sensor Full:** Conceptual design ready for validation
- 📊 Noise analysis, power consumption, and linearity characterized

### Key Files

**128-Sensor Base (Proven Design):**
```
analog/ltspice_128_half_circuits/
├── asic_128_pressure_half.asc      ← PRESSURE PATH
├── asic_128_temperature_half.asc   ← TEMPERATURE PATH
└── simulation_results/
    ├── ac_analysis/                # Frequency response
    ├── transient_analysis/         # Time-domain behavior
    ├── noise_analysis/             # Input-referred noise
    └── power_analysis/             # Supply current, dissipation
```

**256-Sensor Concept:**
```
analog/ltspice_256_concept/
├── schematics/
│   └── asic_256_analog_circuit.asc ← FULL 256 DESIGN
├── sim_scripts/
│   ├── run_ac_analysis.cir
│   ├── run_transient.cir
│   └── run_monte_carlo.cir
└── waveforms/
```

### Running Analog Simulations

**GUI Mode (Interactive):**
```bash
cd thesis_256/analog/ltspice_128_half_circuits
ltspice asic_128_pressure_half.asc
# Opens LTSpice GUI for interactive design & simulation
```

**Batch Mode (Automated):**
```bash
cd thesis_256/analog/ltspice_256_concept/sim_scripts
ngspice run_ac_analysis.cir
ngspice run_transient.cir
# Results saved to ../waveforms/
```

### Key Performance Metrics
- **Supply Voltage:** 1.8V or 3.3V (configurable)
- **Power Consumption:** Target <10µW
- **Input-Referred Noise:** TBD (under characterization)
- **Conversion Rate:** TBD
- **Resolution:** TBD bits

---

## 🔧 Digital Design

### Current Status
- 🔄 RTL development in progress
- 📋 UVM testbench framework established
- ⏳ Coverage metrics to be defined

### Key Components

**RTL Modules:**
```
digital/rtl_uvm_archive/rtl/
├── adc_controller.v     # Main ADC finite state machine
├── data_path.v          # Datapath & multiplexing
├── top.v                # Top-level integration
└── lib/                 # Standard cell definitions
```

**Verification:**
```
digital/rtl_uvm_archive/tb/
├── tb_adc_controller.sv # Component testbench
├── uvm_testbench.sv     # SystemVerilog UVM framework
├── sequences.sv         # Test sequences
└── scoreboard.sv        # Verification automation
```

### Running Digital Simulations

**Simulate RTL:**
```bash
cd thesis_256/digital/rtl_uvm_archive
make sim         # Runs Verilator + VVP (Verilog simulator)
make gui         # Opens GTKWave to view waveforms
make clean       # Removes build artifacts
```

**Run UVM Tests:**
```bash
make sim_uvm     # Runs UVM testbench
make coverage    # Generates coverage report
```

### Test Results
*To be populated as simulations complete*

---

## 🔀 Mixed-Signal Integration

### Approach: ngspice + Verilator Co-Simulation

**Architecture:**
```
┌─────────────────┐
│  Analog Subnet  │
│   (LTSpice)     │
│   ngspice       │
└────────┬────────┘
         │
    [A2D Bridge]
         │
    ┌────┴─────┐
    │ d_cosim   │  ← Co-simulation block
    │ (ngspice) │
    └────┬─────┘
         │
    [D2A Bridge]
         │
┌────────▼────────┐
│ Digital Subnet  │
│   (Verilog)     │
│  Verilator      │
└─────────────────┘
```

### Status
✅ Co-simulation framework tested on demo counter  
🔄 Integrating with actual ADC circuit  
⏳ Full mixed-signal validation in progress

### Running Mixed-Signal Simulations

See [Mixed-Signal README](mixed_signal/README.md) for complete setup guide.

**Quick Start:**
```bash
cd thesis_256/mixed_signal/simulation_archive

# Compile Verilog to shared library
make compile

# Run co-simulation
make run

# View results
cat output.txt
```

---

## 📊 Design Flow Timeline

| Phase | Status | Deliverable |
|-------|--------|-------------|
| **1. Analog Design & Validation** | 🟡 60% | Schematics, sim results |
| **2. Digital RTL Development** | 🟡 40% | RTL code, testbenches |
| **3. Mixed-Signal Integration** | 🟡 20% | Co-sim environment |
| **4. Physical Design (Synthesis)** | 🔴 0% | Netlist, gates |
| **5. Place & Route (PnR)** | 🔴 0% | GDS-II layout |
| **6. Verification (LVS/DRC/STA)** | 🔴 0% | Sign-off checks |

---

## 🛠️ Required Tools & Versions

| Tool | Version | Purpose |
|------|---------|---------|
| **ngspice** | 46+ | Analog simulation |
| **Verilator** | 5.048+ | Digital simulation |
| **LTSpice** | Latest | Interactive schematic entry |
| **Vivado** | 2024.x | (Optional) FPGA prototyping |
| **Docker** | 20+ | Container for iic-osic-tools |

### Installation

**Using Docker (Recommended):**
```bash
docker run -it -v $(pwd):/work ghcr.io/iic-jku/iic-osic-tools:latest bash
cd /work/thesis_256
```

**Native Installation (Ubuntu/Debian):**
```bash
sudo apt-get install ngspice verilator gtkwave
# Requires ngspice-46+ and Verilator 5.x+
```

---

## 📝 Documentation Files

- **[analog/README.md](analog/README.md)** - Detailed analog design docs
- **[digital/README.md](digital/README.md)** - RTL & verification guide
- **[mixed_signal/README.md](mixed_signal/README.md)** - Co-sim setup
- **[docs/specifications.md](docs/specifications.md)** - Full architecture spec
- **[docs/simulation_guide.md](docs/simulation_guide.md)** - Step-by-step sim guide

---

## 🔗 Key References

- **Thesis Document:** [documents/thesis_256/](../../documents/thesis_256/)
- **Previous Work (thesis_16):** [../thesis_16/](../thesis_16/)
- **Shared Tools:** [../../tools/](../../tools/)
- **EDA Tutorials:** [../../tools/eda_references/](../../tools/eda_references/)

---

## 💡 Next Steps

1. **Analog:** Complete 256-sensor design validation
2. **Digital:** Finish RTL coding + UVM verification
3. **Mixed-Signal:** Integrate full ADC in co-simulation
4. **Synthesis:** Run RTL synthesis (Yosys)
5. **Physical Design:** Place & route (OpenLane/Magic)

---

## 📞 Questions & Support

For design questions, refer to:
- Analog issues → See [analog/README.md](analog/README.md)
- Digital issues → See [digital/README.md](digital/README.md)
- Co-sim issues → See [mixed_signal/README.md](mixed_signal/README.md)

**Author:** Pallab Pal  
**Last Updated:** 2026-06-08
