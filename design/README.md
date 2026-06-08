# Design Projects

**Location:** `/design/`

All ASIC and mixed-signal design projects are organized here with a **flat, professional structure**.

---

## 📋 Structure

```
design/
├── thesis_16/                    📚 REFERENCE PROJECT
│   ├── analog/                   # LTSpice analog circuits
│   ├── digital/                  # Complete digital design flow
│   │   ├── rtl/                  # Verilog RTL modules
│   │   ├── dv/                   # Design verification (testbenches)
│   │   ├── lint/                 # Lint/static analysis
│   │   ├── cdc/                  # Clock domain crossing checks
│   │   ├── sta/                  # Static timing analysis
│   │   ├── synthesis/            # Logic synthesis (gates)
│   │   └── pdflow/               # Physical design (place & route)
│   └── mixed_signal/             # Analog + digital co-simulation
│
└── thesis_256/                   ⭐ PRIMARY ACTIVE PROJECT
    ├── analog/                   # LTSpice analog circuits
    ├── digital/                  # Complete digital design flow
    │   ├── rtl/                  # Verilog RTL modules
    │   ├── dv/                   # Design verification (testbenches)
    │   ├── lint/                 # Lint/static analysis
    │   ├── cdc/                  # Clock domain crossing checks
    │   ├── sta/                  # Static timing analysis
    │   ├── synthesis/            # Logic synthesis (gates)
    │   └── pdflow/               # Physical design (place & route)
    └── mixed_signal/             # Analog + digital co-simulation
```

---

## 🎯 Project Folders

### **thesis_16/** - Reference Design
- ✅ Completed 16-sensor ADC design
- Use as reference for best practices
- All simulations & verification complete
- Good starting point for learning

### **thesis_256/** - Active Project
- 🟡 256-sensor ultra-low-power ADC
- Current development focus
- Integration of analog + digital subsystems
- Status: Mixed-signal co-sim in progress

---

## 📂 Digital Flow Subdirectories

Each project's `digital/` folder contains:

| Folder | Purpose | Tools |
|--------|---------|-------|
| **rtl/** | Verilog RTL + UVM testbenches | Verilator, VCS, Vivado |
| **dv/** | Design verification & testing | UVM, testbenches |
| **lint/** | Static code analysis | Verilator lint, Slang |
| **cdc/** | Clock domain crossing analysis | SpyGlass, formal |
| **sta/** | Timing analysis & sign-off | OpenSTA, Vivado |
| **synthesis/** | RTL to gates | Yosys, Vivado |
| **pdflow/** | Place, route, design rules | OpenLane, Magic |

---

## 🚀 Quick Navigation

### Analog Design
```bash
cd design/thesis_256/analog
# LTSpice files: *.asc (schematics)
# Simulation scripts: *.cir
```

### Digital RTL
```bash
cd design/thesis_256/digital/rtl
# Verilog: *.v
# Testbenches: *.sv
```

### Mixed-Signal Co-Sim
```bash
cd design/thesis_256/mixed_signal
# ngspice + Verilator integration
```

---

## ✅ Next Steps

1. **Analog:** Complete 256-sensor schematic validation
2. **Digital:** Finish RTL coding & UVM verification
3. **Mixed-Signal:** Run co-simulation tests
4. **Synthesis:** Convert RTL to netlist
5. **PnR:** Physical design flow (OpenLane)
6. **Verification:** LVS, DRC, STA sign-off

---

**Author:** Pallab Pal  
**Updated:** 2026-06-08
