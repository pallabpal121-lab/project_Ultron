# Mixed-Signal Integration - Thesis_256

**Component:** Analog + Digital Co-Simulation  
**Status:** 🟡 Framework validated, integrating full ADC  
**Approach:** ngspice (analog) + Verilator (digital) co-simulation

---

## 📋 Overview

This directory contains the **mixed-signal verification environment** where analog and digital blocks interact via co-simulation. The ngspice simulator controls analog circuits while Verilator runs compiled Verilog, with bridges converting signals between analog and digital domains.

**Architecture:**
```
    Analog Testbench (ngspice)
            ↓
    [Analog-to-Digital Bridge]
            ↓
    Digital Verilog (Verilator)
            ↓
    [Digital-to-Analog Bridge]
            ↓
    Result: Mixed-Signal Waveforms
```

---

## 🗂️ Structure

```
mixed_signal/
├── README.md                        # This file
├── simulation_archive/              # Main co-sim environment
│   ├── counter.v                    # Example Verilog module
│   ├── tb_mixed.cir                 # ngspice testbench
│   ├── build_cosim.py               # Python build automation
│   ├── Makefile                     # Build & run targets
│   ├── counter_obj_dir/             # Verilator build output
│   │   ├── Vlng.h                   # Generated C++ header
│   │   ├── Vlng.cpp                 # Generated C++ module
│   │   ├── Vlng_lngwin.so           # Compiled shared lib
│   │   └── ...
│   │
│   └── output.txt                   # Simulation results
│
└── generated_reports/               # Analysis & results
    ├── power_analysis.txt
    ├── timing_summary.txt
    └── mixed_signal_verification.md
```

---

## 🚀 Quick Start

### 1. Prerequisites

**Docker (Recommended):**
```bash
docker run -it -v $(pwd):/work iic-osic-tools bash
cd /work/thesis_256/mixed_signal/simulation_archive
```

**Native (Requires ngspice-46 + Verilator 5.x+):**
```bash
sudo apt-get install ngspice verilator python3
```

### 2. Compile Verilog to Shared Library

```bash
cd simulation_archive
make compile
```

**What happens:**
- `build_cosim.py` invokes Verilator
- Verilator generates C++ from Verilog (counter.v)
- C++ compiled to shared object (counter_obj_dir/*.so)
- Shared library ready for ngspice to load

### 3. Run Co-Simulation

```bash
make run
```

**Output:**
```
*** Co-Simulation Complete ***
=== Analog + Digital Results ===
Time (s) | Analog_V | Digital_State
0        | 0.0      | 0
...
1e-6     | 1.8      | 1
...
```

Results saved to `output.txt`

### 4. View Waveforms

```bash
gtkwave output.vcd &
# Opens GTKWave to visualize mixed-signal waveforms
```

---

## 📝 Understanding the Co-Simulation

### The SPICE Testbench (tb_mixed.cir)

```spice
* ngspice co-simulation testbench
.title Mixed-Signal ADC Co-Sim

* Load compiled Verilog module
.lib /path/to/counter.so

* Define digital stimulus
.ic all=0
.tran 0 10u 0 10n

* d_cosim block: bridges analog ↔ digital
Xdut A2D D2A counter_instance digital_signals

* Analog circuit
V_in in 0 PWL(0 0 1u 3.3 2u 3.3 10u 0)
C1 in out 1p
R1 out 0 1Meg

.control
run
print all > output.txt
quit
.endc

.end
```

**Key Components:**
1. **`.lib` statement** - Loads compiled Verilog shared library
2. **`d_cosim` block** - ngspice co-simulation interface (bridges A/D)
3. **Analog testbench** - Stimulus and measurement circuits
4. **`.control` section** - Automation commands

### Verilator Compilation Flow

```bash
counter.v (Verilog)
    ↓
[verilator counter.v --cc -Mdir counter_obj_dir]
    ↓
Vlng.h, Vlng.cpp (C++)
    ↓
[g++ -shared -fPIC ...]
    ↓
counter_obj_dir/*.so (Shared Library)
```

The Python script `build_cosim.py` automates this entire flow.

---

## 🎯 Example: Counter Co-Simulation

### Verilog Digital Block (counter.v)

```verilog
module counter (
  input clk,
  input rst,
  input enable,
  output [7:0] count
);

reg [7:0] count_reg;

always @(posedge clk or negedge rst) begin
  if (!rst)
    count_reg <= 8'b0;
  else if (enable)
    count_reg <= count_reg + 1;
end

assign count = count_reg;

endmodule
```

### SPICE Testbench (tb_mixed.cir)

```spice
* Counter + Analog Sensor Co-Simulation

* Stimulus: 1kHz clock
Vclk clk 0 PULSE(0 3.3 0 1n 1n 499n 1u)

* Reset pulse
Vrst rst 0 PULSE(3.3 0 100n 1n 1n 1u 2u)

* Enable signal from analog sensor
Venable enable 0 PULSE(0 3.3 0 1n 1n 100n 200n)

* Co-simulation block
Xdut clk rst enable count counter

* Transient analysis: 10µs, 10ns steps
.tran 0 10u 0 10n
```

---

## 🔧 Build System

### Makefile Targets

```bash
make compile    # Build Verilog → shared library
make run        # Execute co-simulation
make gui        # Open GTKWave waveform viewer
make clean      # Remove all build artifacts
make help       # Show all targets
```

### Python Build Script (build_cosim.py)

Automates Verilator compilation:

```python
#!/usr/bin/env python3
import subprocess
import os

# Verilator parameters
verilator_cmd = [
    'verilator',
    '-Mdir', 'counter_obj_dir',
    '--cc',
    '--prefix', 'Vlng',
    '--CFLAGS', '-fpic',
    'counter.v'
]

# Compile Verilog → C++
subprocess.run(verilator_cmd, check=True)

# Compile C++ → shared library
g_cmd = [
    'g++', '-shared', '-fPIC',
    '-o', 'counter_obj_dir/Vlng_lngwin.so',
    'counter_obj_dir/Vlng.cpp',
    'counter_obj_dir/Vlng__Dpi.cpp'
]
subprocess.run(g_cmd, check=True)
```

---

## 📊 Results Analysis

### Output Format

```
time        v(analog_in)    v(count_bits)
0           0.0             00000000
1e-7        0.1             00000000
5e-7        0.5             00000001
1e-6        1.8             00000010
...
```

### Extracting Data

**Using ngspice's `.meas` statements:**
```spice
.measure tran rise_time WHEN v(count)=1.65 RISE=1
.measure tran fall_time WHEN v(count)=1.65 FALL=1
.measure tran delay PARAM='fall_time - rise_time'
```

**Post-processing with Python:**
```python
import numpy as np
import matplotlib.pyplot as plt

# Read output
data = np.loadtxt('output.txt', skiprows=2)
time = data[:, 0]
analog = data[:, 1]
digital = data[:, 2]

# Plot
plt.figure(figsize=(12, 6))
plt.plot(time*1e6, analog, label='Analog Input')
plt.plot(time*1e6, digital, label='Digital Output')
plt.xlabel('Time (µs)')
plt.ylabel('Voltage (V)')
plt.legend()
plt.grid()
plt.savefig('cosim_results.png')
```

---

## 🔗 Integration with Full ADC

### Adding Analog ADC Circuit

Replace the simple `counter.v` with full ADC RTL:

```spice
* tb_adc_mixed.cir - ADC + Analog Front-End Co-Sim

* Load compiled ADC Verilog
.lib adc_rtl.so

* Analog front-end (from thesis_256/analog/)
.include ../analog/ltspice_256_concept/schematics/asic_256_analog_circuit.asc

* Bridge analog ADC output to digital input
Xbridge analog_in digital_bits adc_rtl

* Pressure sensor stimulus
V_sensor sensor 0 DC 0 AC 0 SIN(1.65 0.165 1k)

.tran 0 100u 0 100n
```

### Preparing Digital ADC RTL

1. **Extract ADC controller from thesis_256/digital/rtl/**
2. **Create wrapper module:**
   ```verilog
   module adc_wrapper (
     input clk, rst,
     input [9:0] analog_data,
     output [7:0] digital_out,
     output ready
   );
   
   adc_controller inst(
     .clk(clk),
     .rst(rst),
     .analog_in(analog_data),
     .digital_out(digital_out),
     .ready(ready)
   );
   
   endmodule
   ```
3. **Update Makefile & rebuild**

---

## 📈 Performance Characterization

### Metrics to Measure

**Analog Side:**
- Input signal shape & amplitude
- Settling time to steady-state
- Noise on analog rails

**Digital Side:**
- Conversion delay (time from analog change to digital update)
- Data output valid signal timing
- Readout interface behavior

**System Level:**
- Mixed-signal throughput
- Latency end-to-end
- Power consumption (analog + digital)

### Example Measurement

```spice
.measure tran max_analog MAX v(analog_in)
.measure tran min_analog MIN v(analog_in)
.measure tran analog_settled WHEN v(analog_out)=1.65 RISE=1
.measure tran dig_response WHEN v(digital_out)=0xFF
.measure tran conversion_delay PARAM='dig_response - analog_settled'
```

---

## 🚨 Troubleshooting

### Issue: ngspice can't find .so library
**Solution:**
```bash
# Make sure build completed successfully
make clean
make compile
# Check .so file exists
ls -la counter_obj_dir/*.so
```

### Issue: Verilator compilation fails
**Solution:**
```bash
# Update build_cosim.py with correct paths
# Verify Verilator installation
verilator --version
# Should show: Verilator 5.x.x
```

### Issue: Co-sim doesn't produce output
**Solution:**
```spice
* Add debug output to .control section
.control
set hcopydevtype=postscript
run
set wr_singlescale
set wr_vecnames
option numdgt=7
wrdata output.txt v(*)
quit
.endc
```

---

## 📚 References

**ngspice Documentation:**
- [ngspice Manual - d_cosim](https://ngspice.sourceforge.io/docs/ngspice-manual.html#cosim)
- Co-simulation examples in ngspice source

**Verilator Documentation:**
- [Verilator User Manual](https://verilator.org/guide/latest/)
- Language support & compilation options

**Mixed-Signal Design:**
- Carsten Wulff's tutorials: https://analogicus.com/
- Verilator + ngspice examples

**Within This Repository:**
- [../analog/README.md](../analog/README.md) - Analog design details
- [../digital/README.md](../digital/README.md) - Digital RTL details
- [../../tools/eda_references/](../../tools/eda_references/) - Reference designs

---

## ✅ Checklist: Integration Steps

- [ ] Compile example counter design
- [ ] Run demo co-simulation successfully
- [ ] Verify output.txt generated correctly
- [ ] View waveforms in GTKWave
- [ ] Understand d_cosim testbench architecture
- [ ] Extract full ADC analog circuit
- [ ] Compile full ADC Verilog
- [ ] Create ADC co-simulation testbench
- [ ] Run full ADC mixed-signal sim
- [ ] Validate against standalone sims
- [ ] Document any discrepancies

---

**Author:** Pallab Pal  
**Created:** 2026-06-08  
**Last Updated:** 2026-06-08
