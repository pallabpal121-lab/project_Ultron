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

## 🗂️ Repository Structure - CLEAN & PROFESSIONAL

```
project_Ultron/
│
├── README.md                          # This file
├── .gitignore                         # Git exclusions (build artifacts, simulations)
│
├── design/                            🎯 ALL DESIGN FILES (CLEAN)
│   ├── README.md
│   │
│   ├── thesis_16/                     📚 REFERENCE PROJECT
│   │   ├── analog/                    # LTSpice circuits & sims
│   │   ├── digital/                   # Complete digital flow
│   │   │   ├── rtl/                   # Verilog RTL + UVM tests
│   │   │   ├── dv/                    # Design verification
│   │   │   ├── lint/                  # Static analysis
│   │   │   ├── cdc/                   # Clock domain crossing
│   │   │   ├── sta/                   # Static timing analysis
│   │   │   ├── synthesis/             # Logic synthesis
│   │   │   └── pdflow/                # Physical design flow
│   │   └── mixed_signal/              # Analog + digital co-sim
│   │
│   └── thesis_256/                    ⭐ PRIMARY ACTIVE PROJECT
│       ├── analog/                    # LTSpice circuits & sims
│       ├── digital/                   # Complete digital flow
│       │   ├── rtl/                   # Verilog RTL + UVM tests
│       │   ├── dv/                    # Design verification
│       │   ├── lint/                  # Static analysis
│       │   ├── cdc/                   # Clock domain crossing
│       │   ├── sta/                   # Static timing analysis
│       │   ├── synthesis/             # Logic synthesis
│       │   └── pdflow/                # Physical design flow
│       └── mixed_signal/              # Analog + digital co-sim
│
├── documents/                         📄 ALL THESIS & PAPERS (FLAT)
│   ├── README.md
│   ├── final_documents/               # ✅ ALL PDFs HERE
│   │   ├── IEEE_Research_Paper.pdf
│   │   ├── my_thesis.pdf
│   │   ├── thesis_ppt.pdf
│   │   └── thesis_ppt.pptx
│   ├── latex_source_and_build/        # LaTeX source files
│   ├── reference_documents/           # References & backgrounds
│   ├── images/                        # Diagrams & figures
│   ├── new_images/                    # Updated graphics
│   ├── presentation/                  # Presentation files
│   ├── submission_materials/          # Thesis submission docs
│   ├── corrections_to_review/         # Feedback from professors
│   └── assets/                        # Logos & resources
│
└── tools/                             🔧 SHARED UTILITIES
    ├── README.md
    ├── helper_scripts/                # Build automation scripts
    ├── eda_references/                # Reference designs & materials
    ├── editor_settings/               # IDE configurations
    └── behavioral_model_guides/       # LTSpice behavioral models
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
