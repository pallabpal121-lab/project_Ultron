# Project Ultron - EDA & ASIC Design Repository

**Author:** Pallab Pal  
**Repository:** [GitHub - project_Ultron](https://github.com/pallabpal121-lab/project_Ultron)  
**Focus:** Analog/Mixed-Signal ASIC Design for 256-Sensor Ultra-Low-Power System

---

## 📋 Project Overview

This repository contains the complete design flow and implementation of **Thesis_256**: an ultra-low-power analog-to-digital converter (ADC) and mixed-signal circuit for a 256-sensor pressure measurement system. 

**Key Components:**
- **Analog Design:** Low-noise, low-power ADC circuits (LTSpice schematics & simulations)
- **Digital Design:** Verilog RTL, testbenches, and UVM verification
- **Mixed-Signal Integration:** Co-simulation of analog + digital blocks using ngspice + Verilator
- **Physical Design:** Layout, place & route (LVS, DRC, STA, power analysis)

---

## 🗂️ Repository Structure

```
project_Ultron/
│
├── README.md                          # This file
├── .gitignore                         # Git exclusions (build artifacts, simulations)
├── .github/
│   └── workflows/                     # GitHub Actions CI/CD (future)
│
├── thesis_256/                        ⭐ PRIMARY ACTIVE PROJECT
│   ├── README.md                      # Thesis_256 project guide
│   ├── analog/                        # Analog circuit design
│   │   ├── README.md
│   │   ├── ltspice_256_concept/       # ADC circuit concepts
│   │   ├── ltspice_128_half_circuits/ # Half-circuit variants
│   │   └── simulation_outputs/        # Raw simulation results (Git-ignored)
│   │
│   ├── digital/                       # Digital logic & verification
│   │   ├── README.md
│   │   ├── rtl_uvm_archive/           # Verilog RTL + UVM testbenches
│   │   ├── sim/                       # Simulation scripts & waveforms
│   │   └── tb/                        # Digital testbenches
│   │
│   ├── mixed_signal/                  # Analog + Digital Co-simulation
│   │   ├── README.md
│   │   ├── simulation_archive/        # ngspice + Verilator co-sim
│   │   └── generated_reports/         # Simulation reports
│   │
│   └── docs/                          # Design documentation
│       ├── specifications.md
│       ├── implementation_notes.md
│       └── simulation_guide.md
│
├── thesis_16/                         📚 REFERENCE/ARCHIVE
│   ├── README.md
│   ├── analog/
│   ├── digital/
│   └── mixed_signal/
│
├── tools/                             🔧 SHARED UTILITIES
│   ├── README.md
│   ├── helper_scripts/                # Build, compile, simulation scripts
│   │   ├── compile_pdfs.sh
│   │   ├── init_project.sh
│   │   └── mixed_signal_build.py
│   │
│   ├── eda_references/                # Reference materials & tools
│   │   ├── schematics_link
│   │   ├── reference_asic_pressure.asc
│   │   └── xschem_verilog_cosim/      # Reference co-sim examples
│   │
│   ├── editor_settings/               # IDE configurations
│   │   └── vscode_settings/
│   │
│   └── project_index/
│       └── thesis_16/
│
├── design/ & documents/               📦 LEGACY (For Reference)
│   └── See archive/ for historical work
│
└── archive/                           📦 OLD VERSIONS/EXPERIMENTS
    ├── design/                        # Old design iterations
    ├── Thesis_2026/                   # Previous year's work
    └── README.md
```

---

## 🚀 Quick Start

### Prerequisites
- **Docker:** `iic-osic-tools` container with ngspice-46 & Verilator-5.048
- **Git:** Version control for this repository
- **Make:** Build automation (optional but recommended)

### Clone Repository
```bash
git clone https://github.com/pallabpal121-lab/project_Ultron.git
cd project_Ultron
```

### Key LTspice Files

**128-Sensor Half-Circuit (Validated Base):**
```bash
thesis_256/analog/ltspice_128_half_circuits/asic_128_pressure_half.asc
thesis_256/analog/ltspice_128_half_circuits/asic_128_temperature_half.asc
```

**256-Sensor Concept:**
```bash
thesis_256/analog/ltspice_256_concept/schematics/asic_256_analog_circuit.asc
```

### Run Analog Simulation (LTSpice)
```bash
cd thesis_256/analog/ltspice_256_concept
# Open in LTSpice GUI or run ngspice directly
ngspice circuit.cir
```

### Run Digital Simulation (Verilator/UVM)
```bash
cd thesis_256/digital/rtl_uvm_archive
make sim  # Requires Verilator + Verilog simulator
```

### Run Mixed-Signal Co-Simulation
```bash
cd thesis_256/mixed_signal/simulation_archive
make compile  # Compile Verilog → C++ → shared object
make run      # Run ngspice + Verilator co-sim
```

See [Mixed-Signal Guide](thesis_256/mixed_signal/README.md) for detailed instructions.

---

## 📊 Design Flow

```
Analog Design          Digital Design
   (LTSpice)     →       (Verilog)
      ↓                      ↓
   Schematics           RTL & Testbenches
      ↓                      ↓
   Simulations          UVM Verification
      ↓                      ↓
      └──→ Co-Simulation ←──┘
            (ngspice + Verilator)
                ↓
         Mixed-Signal Validation
                ↓
          Physical Design
          (Synthesis, PnR, STA)
```

---

## 📚 Documentation

- **[Thesis_256 Guide](thesis_256/README.md)** - Main project documentation
- **[Analog Design Guide](thesis_256/analog/README.md)** - Circuits, simulations, results
- **[Digital Design Guide](thesis_256/digital/README.md)** - RTL, verification flow
- **[Mixed-Signal Integration](thesis_256/mixed_signal/README.md)** - Co-simulation setup
- **[Tools & Scripts](tools/README.md)** - Build automation, utilities

---

## 🔗 Key Technologies

| Component | Tool | Version |
|-----------|------|---------|
| Analog Simulation | ngspice | 46+ |
| Digital Simulation | Verilator | 5.048+ |
| RTL Verification | UVM | 1.2+ |
| Layout/PnR | OpenLane | Latest |
| Container | Docker | iic-osic-tools |

---

## 📝 Git Workflow

**Branch Convention:**
- `main` - Stable, tested version
- `develop` - Active development
- `feature/feature-name` - Feature branches
- `archive/*` - Old or experimental versions

**Commit Message Format:**
```
[SCOPE] Brief description

More detailed explanation if needed.
- Bullet points for changes
- Reference issues: #123

Scope examples: [analog], [digital], [mixed-signal], [docs], [ci]
```

---

## ⚙️ CI/CD & Automation

*Note: GitHub Actions workflows currently disabled.*

Future workflows planned:
- Verilog linting & simulation
- LTSpice batch simulation
- Mixed-signal co-sim automated tests
- Report generation & archival

---

## 🤝 Contributing

For local changes:
1. Create a feature branch: `git checkout -b feature/your-feature`
2. Make changes and test locally
3. Commit with meaningful messages
4. Push and create a Pull Request

---

## 📞 Contact & Resources

- **Author:** Pallab Pal
- **Repository:** https://github.com/pallabpal121-lab/project_Ultron
- **EDA Tools:** [IIC-OSIC-TOOLS](https://github.com/iic-jku/iic-osic-tools)
- **ngspice:** https://ngspice.sourceforge.io/
- **Verilator:** https://verilator.org/

---

**Last Updated:** 2026-06-08  
**Status:** 🟢 Active Development

The document tree is kept for required project deliverables only: final PDFs, paper/PPT material, thesis source, reference PDFs, images, and submission files.

## Generated Output Policy

LTspice and simulator outputs such as `.raw`, `.log`, `.net`, `.wdb`, `.pb`, `.jou`, `xsim.dir/`, `*_obj_dir/`, and `simulation_outputs_local/` are ignored by Git. Regenerate those locally when needed.
