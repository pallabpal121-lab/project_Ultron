# Digital Design - Thesis_256 RTL & Verification

**Component:** Digital Control Logic & Verification  
**Status:** 🟡 RTL development in progress  
**Framework:** Verilog + UVM (Universal Verification Methodology)

---

## 📋 Overview

This directory contains all digital design files including:
- **RTL modules:** Verilog design of ADC controller, data path, and interface logic
- **Testbenches:** Directed tests and automated UVM verification
- **Simulations:** Waveforms and coverage reports
- **Build system:** Makefiles for compilation and simulation

---

## 🗂️ Structure

```
digital/
├── README.md                        # This file
├── rtl_uvm_archive/                 # Main RTL & verification
│   ├── rtl/                         # Verilog RTL modules
│   │   ├── adc_controller.v         # Main FSM controller
│   │   ├── data_path.v              # Datapath & multiplexing
│   │   ├── top.v                    # Top-level integration
│   │   └── lib/                     # Standard cell library
│   │
│   ├── tb/                          # Testbenches
│   │   ├── tb_adc_controller.sv     # Component-level test
│   │   ├── uvm_testbench.sv         # UVM framework
│   │   ├── sequences.sv             # UVM test sequences
│   │   ├── scoreboard.sv            # Response checking
│   │   ├── env.sv                   # UVM test environment
│   │   └── test_*.sv                # Individual test cases
│   │
│   ├── Makefile                     # Build automation
│   └── simulation_log.txt           # Build & run output
│
├── sim/                             # Simulation outputs
│   ├── waveforms/
│   │   ├── *.vcd                    # Value change dump files
│   │   └── *.lxt                    # Verilator waveforms
│   │
│   └── logs/
│       ├── compile.log              # Compilation log
│       ├── sim.log                  # Simulation log
│       └── coverage.txt             # Coverage report
│
└── tb/                              # Additional testbenches
    ├── test_basic.v                 # Basic functionality test
    ├── test_corner_cases.v          # Edge cases
    └── test_stress.v                # Stress/performance test
```

---

## 🎯 RTL Modules

### adc_controller.v

**Purpose:** Main finite state machine controlling ADC operation

```verilog
module adc_controller (
  // Clock & Reset
  input clk,
  input rst_n,
  
  // Interface
  input start_conversion,
  output busy,
  output conversion_done,
  
  // Analog Interface
  output adc_enable,
  input analog_ready,
  
  // Data Interface
  output [9:0] adc_data,
  output data_valid
);

// States
localparam IDLE = 2'b00;
localparam CONVERTING = 2'b01;
localparam READING = 2'b10;
localparam DONE = 2'b11;

// FSM Logic
always @(posedge clk or negedge rst_n) begin
  if (!rst_n) begin
    state <= IDLE;
  end else begin
    case(state)
      IDLE: if (start_conversion) state <= CONVERTING;
      CONVERTING: if (analog_ready) state <= READING;
      READING: state <= DONE;
      DONE: state <= IDLE;
    endcase
  end
end

endmodule
```

**Key Signals:**
| Signal | Direction | Purpose |
|--------|-----------|---------|
| `clk` | Input | System clock |
| `rst_n` | Input | Active-low reset |
| `start_conversion` | Input | Trigger ADC conversion |
| `busy` | Output | Conversion in progress |
| `adc_data` | Output | 10-bit converted result |
| `data_valid` | Output | Data ready flag |

### data_path.v

**Purpose:** Multiplexer, signal conditioning, and output register

```verilog
module data_path (
  input clk, rst_n,
  input [15:0] analog_in [0:15],    // 16 channels
  input [3:0] channel_sel,           // Channel selection
  output [9:0] output_data
);

// Multiplexer
wire [15:0] mux_out = analog_in[channel_sel];

// Output register
always @(posedge clk or negedge rst_n) begin
  if (!rst_n)
    output_data <= 10'b0;
  else
    output_data <= mux_out[9:0];
end

endmodule
```

### top.v

**Purpose:** Top-level integration of all modules

```verilog
module top (
  // External pins
  input clk,
  input rst_n,
  input [7:0] sensor_in,
  output [7:0] data_out,
  output data_valid
);

// Internal signals
wire adc_enable;
wire [9:0] adc_data;

// Instantiate controller
adc_controller controller (
  .clk(clk),
  .rst_n(rst_n),
  .adc_enable(adc_enable),
  .adc_data(adc_data),
  .data_valid(data_valid)
);

// Connect output
assign data_out = adc_data[7:0];

endmodule
```

---

## 🧪 Testbenches

### Basic Component Test (tb_adc_controller.sv)

```systemverilog
module tb_adc_controller;

// DUT Signals
logic clk, rst_n;
logic start_conversion;
logic [9:0] adc_data;
logic data_valid;

// Instantiate DUT
adc_controller dut (
  .clk(clk),
  .rst_n(rst_n),
  .start_conversion(start_conversion),
  .adc_data(adc_data),
  .data_valid(data_valid)
);

// Clock generation
initial begin
  clk = 0;
  forever #5 clk = ~clk;  // 10ns period = 100MHz
end

// Test sequence
initial begin
  // Reset
  rst_n = 0;
  repeat(5) @(posedge clk);
  rst_n = 1;
  
  // Test: Start conversion
  @(posedge clk) start_conversion = 1;
  @(posedge clk) start_conversion = 0;
  
  // Wait for completion
  wait(data_valid);
  @(posedge clk);
  
  // Check results
  assert(adc_data == 10'h123) else $error("Data mismatch");
  
  $finish;
end

endmodule
```

### UVM Testbench (uvm_testbench.sv)

```systemverilog
import uvm_pkg::*;
`include "uvm_macros.svh"

// Base test
class adc_base_test extends uvm_test;
  `uvm_component_utils(adc_base_test)
  
  adc_env env;
  
  function new(string name = "adc_base_test", uvm_component parent = null);
    super.new(name, parent);
  endfunction
  
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env = adc_env::type_id::create("env", this);
  endfunction
  
  task run_phase(uvm_phase phase);
    super.run_phase(phase);
    phase.raise_objection(this);
    
    // Run test sequences here
    
    phase.drop_objection(this);
  endtask
endclass

// Example test: Basic conversion
class test_basic_conversion extends adc_base_test;
  `uvm_component_utils(test_basic_conversion)
  
  function new(string name = "test_basic_conversion", uvm_component parent = null);
    super.new(name, parent);
  endfunction
  
  task run_phase(uvm_phase phase);
    adc_sequence seq;
    super.run_phase(phase);
    phase.raise_objection(this);
    
    seq = adc_sequence::type_id::create("seq");
    seq.start(env.agent.sequencer);
    
    phase.drop_objection(this);
  endtask
endclass
```

---

## 🚀 Running Simulations

### Option 1: Quick Test (Verilator)

```bash
cd rtl_uvm_archive
make sim
```

**Flow:**
1. Verilator compiles RTL to C++
2. C++ compiled to executable
3. Simulation runs and generates `sim.log`
4. Results displayed to console

### Option 2: Interactive Simulation (VVP)

```bash
cd rtl_uvm_archive
make gui
```

**Opens:**
- GTKWave waveform viewer
- Displays `.vcd` file with all signals
- Interactive zoom, search, etc.

### Option 3: UVM Simulation

```bash
cd rtl_uvm_archive
make sim_uvm
```

**Requirements:**
- UVM library (included in iic-osic-tools)
- SystemVerilog simulator (QuestaSim, VCS, Xcelium)

### Option 4: Full Regression

```bash
cd rtl_uvm_archive
make regression    # Runs all tests
make coverage      # Generates coverage report
```

---

## 🔧 Makefile Targets

```bash
make sim            # Compile & run basic simulation
make gui            # Run simulation + open GTKWave
make sim_uvm        # Run UVM testbench
make coverage       # Generate coverage metrics
make lint           # Static analysis (if linter available)
make clean          # Remove all build artifacts
make help           # Show this help message
```

### Makefile Variables

```makefile
RTL_FILES = rtl/*.v
TB_FILES = tb/*.sv
TESTCASE ?= test_basic

# Verilator options
VFLAGS = --trace --trace-fst -j 4

# Simulator options
SIM_OPTS = +UVM_TESTNAME=$(TESTCASE)
```

---

## 📊 Coverage Analysis

### Enabling Coverage Collection

```verilog
initial begin
  $coverage_control("all", 1);  // Enable all coverage
  run_tests();
  $coverage_save("coverage.db");
end
```

### Running Coverage Report

```bash
make coverage
# Generates: sim/logs/coverage.txt

cat sim/logs/coverage.txt
```

**Example Output:**
```
Statement Coverage:  85%
Branch Coverage:     72%
Expression Coverage: 68%
Toggle Coverage:     91%

Missing Coverage:
  - adc_controller.v line 45: branch not_taken
  - adc_controller.v line 67: expression overflow
```

---

## ✅ Verification Checklist

### Unit Tests
- [ ] `tb_adc_controller.sv` passes
- [ ] `tb_data_path.sv` passes
- [ ] `tb_top.sv` passes
- [ ] All directed tests complete

### UVM Tests
- [ ] `test_basic_conversion` passes
- [ ] `test_multi_channel` passes
- [ ] `test_error_handling` passes
- [ ] `test_stress_patterns` passes

### Coverage Goals
- [ ] Statement coverage >95%
- [ ] Branch coverage >90%
- [ ] All corner cases exercised
- [ ] No coverage gaps

### Regression
- [ ] All tests pass on fresh build
- [ ] Deterministic results (no random failures)
- [ ] Waveforms valid for each test
- [ ] No synthesis warnings

---

## 🔗 Integration with Analog

### Connecting RTL to Analog Circuit

In mixed-signal co-simulation:

1. **Analog ADC outputs 10-bit digital code**
2. **Digital controller processes code**
3. **Output interface provides data to system**

```spice
* tb_adc_cosim.cir - RTL co-sim

* Load compiled RTL
.lib adc_rtl.so

* Analog ADC circuit
Xadc analog_in gnd adc_10bit adc_valid

* Digital controller (from RTL)
Xdigital clk rst adc_10bit adc_valid data_out[0:7]

* Testbench stimulus
V_clock clk 0 PULSE(0 3.3 0 1n 1n 4.95n 10n)
V_rst rst 0 PULSE(3.3 0 10n 1n 1n 1u 2u)

.tran 0 100u 0 100n
```

---

## 📚 Reference Materials

**SystemVerilog Resources:**
- IEEE 1800 Standard (Verilog HDL extensions)
- SystemVerilog quick reference guides

**UVM Framework:**
- UVM 1.2 Class Reference
- uvm.github.io documentation

**Simulation Tools:**
- [Verilator User Guide](https://verilator.org/)
- VVP documentation (part of Icarus Verilog)

**Within This Repository:**
- [../analog/README.md](../analog/README.md) - Analog design
- [../mixed_signal/README.md](../mixed_signal/README.md) - Co-sim integration
- [../../tools/](../../tools/) - Shared scripts & references

---

## 🚨 Troubleshooting

### Issue: Compilation fails
```bash
# Check Verilog syntax
make lint

# Verbose compilation
make clean
make sim VERBOSE=1 2>&1 | head -50
```

### Issue: Simulation produces no output
```bash
# Check if .vcd file was generated
ls -la sim/waveforms/*.vcd

# Run with debug flags
make sim DEBUG=1
```

### Issue: Coverage not generated
```bash
# Make sure simulator supports coverage
# Use appropriate flags in Makefile:
COVERAGE_FLAGS = -coverage=all
```

---

## 📈 Next Steps

1. **Complete RTL coding** - Finish all modules
2. **Develop testbenches** - Unit tests for each module
3. **Run simulations** - Verify functionality
4. **Measure coverage** - Target >90% coverage
5. **Integrate with analog** - Mixed-signal co-sim
6. **Synthesis** - Convert RTL to gates (Yosys)
7. **Physical design** - Place & route (OpenLane)

---

**Author:** Pallab Pal  
**Created:** 2026-06-08  
**Last Updated:** 2026-06-08
