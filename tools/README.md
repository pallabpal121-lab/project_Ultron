# Tools & References

**Purpose:** Shared utilities, EDA tool references, build scripts, and project organization materials

---

## 🗂️ Structure

```
tools/
├── README.md                        # This file
├── helper_scripts/                  # Build automation
│   ├── compile_pdfs.sh              # PDF compilation from LaTeX
│   ├── init_project.sh              # Project initialization
│   ├── mixed_signal_build.py        # Mixed-signal build script
│   └── scratch/                     # Temporary/experimental scripts
│
├── eda_references/                  # Reference materials & tools
│   ├── schematics_link              # Link to reference schematics
│   ├── reference_asic_pressure.asc  # LTSpice reference circuit
│   ├── librelane_counter_reference/ # OpenLane example project
│   │   ├── runs/                    # Build outputs (Git-ignored)
│   │   ├── design.v                 # Example Verilog
│   │   └── config.json              # OpenLane config
│   │
│   └── xschem_verilog_cosim/        # Schematic to Verilog co-sim
│       ├── schematics/              # Xschem schematic files
│       ├── verilog/                 # Generated Verilog
│       ├── simulations/             # Co-sim results
│       └── Makefile
│
├── editor_settings/                 # IDE configurations
│   └── vscode_settings/
│       ├── extensions.json          # Recommended VS Code extensions
│       ├── settings.json            # VS Code workspace settings
│       ├── launch.json              # Debug configuration
│       └── tasks.json               # Build tasks
│
├── behavioral_model_guides/         # LTSpice to behavioral model notes
│   └── thesis_16/                   # Thesis 16 behavioral model guides
│
└── project_index/                   # Project organization
    └── thesis_16/                   # Index for thesis_16 materials
        └── manifest.txt
```

---

## 🔧 Helper Scripts

### compile_pdfs.sh

**Purpose:** Automate LaTeX → PDF compilation for thesis documents

```bash
./compile_pdfs.sh
# Compiles all LaTeX files in documents/ to PDF
# Output: documents/*/output/*.pdf
```

**Usage:**
```bash
cd tools/helper_scripts
./compile_pdfs.sh --watch      # Auto-recompile on changes
./compile_pdfs.sh --thesis_256 # Compile only thesis_256
```

### init_project.sh

**Purpose:** Initialize a fresh project workspace

```bash
./init_project.sh
# Creates directory structure
# Installs dependencies
# Initializes Git submodules (if any)
```

### mixed_signal_build.py

**Purpose:** Automate mixed-signal co-simulation build process

```bash
python3 mixed_signal_build.py [options]

Options:
  --verilog FILE    Verilog source to compile
  --output DIR      Output directory for .so
  --simulate        Run co-simulation after build
  --clean           Remove old build files
```

---

## 📚 EDA References

### reference_asic_pressure.asc

**Purpose:** Reference LTSpice circuit for pressure measurement

**Features:**
- Complete amplification chain
- Biasing networks
- Decoupling capacitors
- Good starting point for new designs

**Usage:**
```bash
cd eda_references
ltspice reference_asic_pressure.asc
# Open in LTSpice and modify for your needs
```

### librelane_counter_reference/

**Purpose:** Complete OpenLane project example (counter)

**Useful for learning:**
- Directory structure conventions
- RTL to GDS flow
- Configuration parameters
- Script-based build system

**Files:**
- `design.v` - Simple Verilog counter
- `config.json` - OpenLane settings
- `runs/*/` - Build outputs (placed, routed, verified)

**To study:**
```bash
cd librelane_counter_reference
cat config.json        # See available options
ls runs/*/result/      # View final layout
```

### xschem_verilog_cosim/

**Purpose:** Example of schematic-driven Verilog co-simulation

**Flow:**
1. Draw circuit in Xschem (schematic editor)
2. Auto-generate Verilog from schematic
3. Simulate with co-simulation testbench

**Key Files:**
- `schematics/*.sch` - Xschem source files
- `verilog/*.v` - Auto-generated Verilog
- `simulations/*.cir` - Co-sim testbenches

---

## ⚙️ Editor Settings

### VS Code Configuration

**To apply these settings:**

1. **Copy settings to workspace:**
   ```bash
   cp -r tools/editor_settings/vscode_settings/.vscode ~/eda/
   ```

2. **Recommended extensions** (from `extensions.json`):
   ```
   - Verilog-HDL/Verilog-HDL-Support
   - LTSpice support extension
   - Python
   - LaTeX Workshop
   - Git Graph
   - Better Comments
   ```

3. **Build tasks** (from `tasks.json`):
   - `Compile Verilog` - Runs Verilator
   - `Run Simulation` - Executes co-sim
   - `Build PDFs` - LaTeX compilation
   - `Git Commit` - Quick commit with message

**Usage in VS Code:**
- Press `Ctrl+Shift+B` to see build tasks
- Click terminal → Run Task to execute

---

## 📋 Behavioral Model Guides

**Purpose:** Documentation for LTSpice behavioral models and simulator setup

**Contents:**
- Behavioral model creation tutorials
- Simulator integration guides
- Parser scripts for model generation
- Analog integration examples

**Reference:** `behavioral_model_guides/thesis_16/`

---

## 📋 Project Index

### thesis_16 Manifest

**File:** `project_index/thesis_16/manifest.txt`

**Purpose:** Index of all thesis_16 materials

**Contents:**
- File inventory
- Description of each component
- Links to documentation
- Checklist of completion status

**To view:**
```bash
cat project_index/thesis_16/manifest.txt
```

---

## 🚀 Common Workflows

### Workflow 1: Running a New Simulation

```bash
# 1. Go to project
cd thesis_256/analog/ltspice_256_concept

# 2. Run simulation
ngspice run_ac_analysis.cir

# 3. Check results
ls ../waveforms/

# 4. Analyze (using reference scripts in tools/)
python3 ../../tools/helper_scripts/analyze_sim.py ../waveforms/ac.txt
```

### Workflow 2: Building Mixed-Signal Co-Sim

```bash
# 1. Navigate to mixed-signal folder
cd thesis_256/mixed_signal/simulation_archive

# 2. Use helper script to build
python3 ../../../tools/helper_scripts/mixed_signal_build.py \
  --verilog counter.v \
  --output . \
  --simulate

# 3. View results
less output.txt
```

### Workflow 3: Compiling Thesis to PDF

```bash
# 1. Generate PDFs
cd tools/helper_scripts
./compile_pdfs.sh

# 2. Check output
ls ../../documents/thesis_256/output/
```

---

## 📖 Adding New References

### Steps to Add a Reference

1. **Create directory:**
   ```bash
   mkdir -p tools/eda_references/my_reference
   ```

2. **Add files:**
   ```bash
   cp my_circuit.asc tools/eda_references/my_reference/
   cp my_script.py tools/eda_references/my_reference/
   ```

3. **Create README:**
   ```bash
   cat > tools/eda_references/my_reference/README.md << 'EOF'
   # My Reference Circuit
   
   Description...
   
   Usage: ...
   EOF
   ```

4. **Commit:**
   ```bash
   git add tools/eda_references/my_reference
   git commit -m "[tools] Add my_reference example"
   ```

---

## 🔗 Quick Links

**Main project folders:**
- [../thesis_256/](../thesis_256/) - Active project
- [../thesis_16/](../thesis_16/) - Reference work
- [../documents/](../documents/) - Thesis & papers

**Within tools:**
- [helper_scripts/](helper_scripts/) - Build automation
- [eda_references/](eda_references/) - Design examples
- [editor_settings/](editor_settings/) - IDE configs

---

## 📝 Contributing

**To add new tools/references:**

1. Create appropriate subdirectory
2. Add files with clear naming
3. Write brief README explaining purpose
4. Update this file to document
5. Commit with `[tools]` prefix in message

**Example:**
```bash
[tools] Add UART reference design with testbench
```

---

## ✅ Checklist: Tool Setup

- [ ] Helper scripts copied and executable
- [ ] EDA references accessible
- [ ] VS Code settings applied
- [ ] Verilog extension working
- [ ] LTSpice integration working
- [ ] Build tasks visible in VS Code
- [ ] Simulation scripts executable

---

**Author:** Pallab Pal  
**Created:** 2026-06-08  
**Last Updated:** 2026-06-08
