# Simulator-Specific Setup Instructions

## ModelSim/Questa (Most Common)

### Basic Compilation
```bash
# Step 1: Start ModelSim
cd your_project_directory
vsim

# Step 2: Create library (if first time)
file mkdir work
vlib work

# Step 3: Compile analog behavioral models
vlog -sv adc_behavioral.sv
vlog -sv dac_behavioral.sv
vlog -sv comparator_behavioral.sv

# Step 4: Compile your RTL
vlog -sv your_rtl_module.sv
vlog -sv your_rtl_controller.sv

# Step 5: Compile testbench
vlog -sv mixed_signal_integration_tb.sv

# Step 6: Simulate
vsim work.mixed_signal_integration_tb
run -all
```

### Command-Line Simulation (Batch Mode)
```bash
vlog -sv *.sv
vsim work.mixed_signal_integration_tb -c \
     -do "wave add *; run -all; quit"
```

### Generate Waveforms
```bash
# Add to testbench or do file
add wave *
add wave -r *
wave zoom fit

# Or in simulation:
vsim> wave add -r *
vsim> run -all
vsim> write signal.wdb
```

### Viewing Real Signals in Waveform Viewer
```tcl
# In ModelSim GUI, right-click on signal → Properties
# Set "Format: Real (Scientific)"
# Or use TCL:

# Configure real signal display
configure wave -signalwidth 200
add wave -noupdate -format Analog -radix default /tb/analog_signal
```

### Useful ModelSim Commands
```bash
# Run simulation
run <time>          # Run for specified time
run -all           # Run until $finish
restart            # Reset simulation

# View signals
add wave *         # Add all signals
add wave -r *      # Recursively add all
delete wave *      # Clear waveforms

# Breakpoints
break /tb/sig      # Set breakpoint on signal change
when /tb/clk      # Stop when condition true

# Time navigation
step               # Single step
step -over         # Step over
step -out          # Step out
continue           # Resume after break
```

### ModelSim TCL Script Example
```tcl
# run_sim.do

# Compile
vlog -sv adc_behavioral.sv
vlog -sv dac_behavioral.sv
vlog -sv mixed_signal_integration_tb.sv

# Run simulation
vsim -gui work.mixed_signal_integration_tb

# Add waveforms
add wave -r *
wave zoom fit

# Run until finish
run -all
exit
```

---

## Synopsys VCS

### Basic Compilation
```bash
# Compile
vcs -sverilog -full64 \
    adc_behavioral.sv \
    dac_behavioral.sv \
    mixed_signal_integration_tb.sv \
    -o simv

# Run
./simv

# With waveforms
./simv -gui
```

### Advanced VCS Options
```bash
vcs -sverilog -full64 \
    -debug_all \               # Enable debugging
    -time ps \                 # Time precision
    -timescale 1ns/1ps \      # Timescale
    +lint=all \               # Run linter
    -o simv

./simv +vcs+flush+all         # Flush output immediately
```

### Generate FSDB Waveform File
```bash
vcs -sverilog \
    -debug_all \
    -fsdb \                    # Enable FSDB format
    -o simv

./simv -gui
# Waveforms saved to top.fsdb
# View with: verdi -f top.fsdb
```

### VCS Makefile Example
```makefile
SOURCES = adc_behavioral.sv dac_behavioral.sv mixed_signal_integration_tb.sv
SIMV = simv
FLAGS = -sverilog -full64 -debug_all

all: compile run

compile:
	vcs $(FLAGS) $(SOURCES) -o $(SIMV)

run:
	./$(SIMV)

debug:
	./$(SIMV) -gui

clean:
	rm -rf $(SIMV) *.daidir *.fsdb *.vcd
```

---

## Cadence Xcelium

### Basic Compilation
```bash
# Create work directory
mkdir work_dir

# Compile
xmvlog -sv adc_behavioral.sv dac_behavioral.sv mixed_signal_integration_tb.sv

# Elaborate
xmelab -access +rwc work.mixed_signal_integration_tb

# Simulate
xmsim work.mixed_signal_integration_tb
```

### With Waveform Dumping
```bash
# Add to testbench
initial begin
    $shm_open("waveforms.shm");
    $shm_probe("AS");
    $shm_probe("F", /tb);
end
```

### Run Script
```bash
# run.sh
#!/bin/bash

# Compile and elaborate
xmvlog -sv *.sv
xmelab -access +rwc work.tb_top

# Run with waveforms
xmsim work.tb_top -input waves.do
```

### Xcelium GUI
```bash
xcelium -sverilog -gui adc_behavioral.sv dac_behavioral.sv mixed_signal_integration_tb.sv
```

---

## Aldec Riviera-PRO

### Basic Compilation
```bash
# Start Riviera
riviera

# In TCL console:
vlib work
vlog -sv adc_behavioral.sv
vlog -sv dac_behavioral.sv
vlog -sv mixed_signal_integration_tb.sv
vsim work.mixed_signal_integration_tb
run -all
```

### Batch Simulation
```bash
vsim -c -do "run -all; exit" work.mixed_signal_integration_tb
```

---

## Open-Source: Icarus Verilog + GTKWave

### Compilation
```bash
# Compile
iverilog -g2012 -o output.vvp adc_behavioral.sv dac_behavioral.sv mixed_signal_integration_tb.sv

# Run
vvp output.vvp

# View waveforms
gtkwave output.vcd
```

### Note on Real Type Support
```bash
# Icarus has partial support for 'real'
# May require workarounds for some SystemVerilog features
# Better to use commercial simulators for analog simulation
```

---

## Vivado (Xilinx)

### TCL Script for Simulation
```tcl
# vivado_sim.tcl

# Create project
create_project sim_project . -part xc7k70tfbv676-1

# Add source files
add_files adc_behavioral.sv
add_files dac_behavioral.sv
add_files mixed_signal_integration_tb.sv
add_files your_rtl_module.sv

# Create fileset
create_fileset -constrset constrs_1

# Set top-level module
set_property top mixed_signal_integration_tb [get_filesets sim_1]

# Configure simulation
set_property -name {xsim.simulate.runtime} -value {10us} -objects [get_filesets sim_1]

# Launch simulation
launch_simulation -simset sim_1 -mode behavioral

# Close project
close_project
```

### GUI Simulation Steps
1. File → New Project
2. Add source files (.sv)
3. Set mixed_signal_integration_tb as top module
4. Tools → Launch Simulation
5. View waveforms

---

## Quick Comparison Table

| Tool | Syntax Support | Real Type | GUI | Batch Mode |
|------|---|---|---|---|
| ModelSim/Questa | ⭐⭐⭐ Full | ✓ Full | ✓ Excellent | ✓ Excellent |
| VCS | ⭐⭐⭐ Full | ✓ Full | ✓ Good | ✓ Excellent |
| Xcelium | ⭐⭐⭐ Full | ✓ Full | ✓ Good | ✓ Excellent |
| Riviera-PRO | ⭐⭐⭐ Full | ✓ Full | ✓ Good | ✓ Good |
| Vivado | ⭐⭐ Limited | ✓ Basic | ✓ Good | ✓ Fair |
| Icarus | ⭐ Limited | ⚠ Partial | ✓ Fair | ✓ Fair |

---

## Environment Setup for Linux/Mac

### Install Simulation Tools

#### ModelSim (Free Educational Version)
```bash
# Download from Intel/Altera website
# Extract and add to PATH
export PATH=$PATH:/path/to/modelsim/bin

# Verify installation
vsim -version
```

#### VCS
```bash
# Usually pre-installed in enterprise environments
# Add to PATH if needed
export VCS_HOME=/opt/synopsys/vcs
export PATH=$PATH:$VCS_HOME/bin
```

---

## Troubleshooting Compilation Issues

### Issue: "Unrecognized language 'sv'"
**Solution:**
```bash
# Add -sv flag to compilation command
vlog -sv your_file.sv

# Or in Vivado:
# Set file type to SystemVerilog
set_property file_type "SystemVerilog" [get_files your_file.sv]
```

### Issue: "'real' type not supported"
**Solution:**
```bash
# Ensure using SystemVerilog mode, not Verilog
vlog -sv your_file.sv  # Correct
# Not: vlog your_file.v  # Wrong

# In VCS:
vcs -sverilog your_file.sv  # Correct
# Not: vcs -v92 your_file.sv  # Wrong
```

### Issue: "Cannot find module 'adc_behavioral'"
**Solution:**
```bash
# Compile in correct order (dependencies first)
vlog -sv adc_behavioral.sv      # First (no dependencies)
vlog -sv mixed_signal_integration_tb.sv  # Second (depends on adc_behavioral)

# Or compile all at once
vlog -sv *.sv  # All files
```

### Issue: "Unrecognized parameter syntax"
**Solution:**
```systemverilog
// Use correct parameter definition
module adc_behavioral #(
    parameter RESOLUTION = 8,
    parameter real REF_VOLTAGE = 1.8  // Correct syntax
) (...);

// Not this:
// parameter real REF_VOLTAGE = 1.8;  // Wrong - outside module header
```

---

## Performance Tuning

### Faster Compilation
```bash
# Incremental compilation (ModelSim)
vlog -sv -incr adc_behavioral.sv

# Parallel compilation (VCS)
vcs -sverilog -parallel 4 *.sv
```

### Faster Simulation
```bash
# Reduce time precision (if appropriate)
`timescale 10ns/1ns  # Larger time unit = faster

# Disable waveform dumping for non-critical runs
// $dumpvars(0, tb);  // Comment out
```

### Memory Management
```bash
# Limit waveform depth
$dumpvars(2, top_module);  // Only 2 levels deep

# Reduce simulation statistics collection
# (Tool-specific options)
```

---

## Useful Aliases (Add to ~/.bashrc or ~/.zshrc)

```bash
# Quick compile and simulate
alias vsim_run='vlog -sv *.sv && vsim work.tb -c -do "run -all; quit"'

# Clean simulation artifacts
alias sim_clean='rm -rf work *.vcd *.fsdb *.wdb *.shm transcript'

# Run VCS with common options
alias vcs_run='vcs -sverilog -full64 -debug_all *.sv && ./simv -gui'
```

---

## Verifying Your Installation

```bash
# Test ModelSim
vsim -version
vsim -?

# Test VCS
vcs -version
vcs -help

# Test Xcelium
xmvlog -version
xmvlog -help

# Compile a simple test
echo 'module test; endmodule' > test.sv
vlog -sv test.sv  # Should succeed
```
