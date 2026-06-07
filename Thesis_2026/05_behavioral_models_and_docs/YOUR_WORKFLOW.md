# Complete Workflow: LTspice → Behavioral Model → RTL Integration

Your exact use case: You have an **LTspice analog circuit** (like what Synopsys sells as behavioral IP) and need to **integrate it with your RTL design** and **verify it works**.

---

## ✅ Quick Reference: What You Need to Do

### 5-Minute Quick Start

```
1. Simulate LTspice circuit
   → Export as CSV
   
2. Run converter:
   python ltspice_converter.py your_data.csv --name my_adc --resolution 8
   
3. Use generated .sv in RTL:
   ```systemverilog
   my_adc u_adc (
       .clk, .rst_n, .start_conversion,
       .analog_input, .digital_output, .conversion_done
   );
   ```

4. Compile and simulate
   vlog -sv my_adc.sv your_rtl.sv testbench.sv
   vsim work.your_testbench
   
5. Verify in waveforms
   Check: Does output match input×gain+offset?
```

---

## 📋 Step-by-Step for Your Analog Circuit

### Step 1: Prepare Your LTspice Circuit

**File: my_analog_circuit.cir**

```
* Your analog circuit designed in LTspice
.title My Analog Circuit

* Power supply
Vcc vcc 0 DC 3.3
Vgnd gnd 0 DC 0

* Your analog blocks here
* Example: Comparator circuit
Vin+ in_plus 0 DC 0
Vin- in_minus 0 DC 0.9

* Actual circuit components
X1 in_plus in_minus vcc gnd output comparator_block

* Measurements to extract
.meas tran v_out FIND V(output) AT 1u
.meas tran i_in FIND I(Vin+) AT 1u

* Sweep or transient analysis
.dc Vin+ 0 3.3 0.05    * Sweep from 0 to 3.3V in 50mV steps

.end
```

### Step 2: Export from LTspice (GUI Method)

1. **Open** `my_analog_circuit.cir` in LTspice
2. **Run** → Run simulation
3. **Right-click** on plot → Export data
4. **Save** as `my_analog_data.csv`

**Alternative: Command Line (Faster)**

For Windows:
```batch
cd C:\your\project\directory
"C:\Program Files\LTC\LTspiceXVII\XVIIx64.exe" -b my_analog_circuit.cir -raw out.raw
REM Then export to CSV using LTspice GUI or online converter
```

---

### Step 3: Convert to Behavioral Model

**Using the provided converter:**

```bash
# Basic usage
python ltspice_converter.py my_analog_data.csv --name my_adc

# With all parameters
python ltspice_converter.py my_analog_data.csv \
    --name my_analog_behavioral \
    --resolution 8 \
    --ref 1.8 \
    --timing 1000 \
    --testbench \
    --output ./models/
```

**Output files:**
- `my_analog_behavioral.sv` - Ready to integrate
- `tb_my_analog_behavioral.sv` - Verification testbench (if --testbench used)

---

### Step 4: Integrate with Your RTL

**Your RTL design file: my_rtl_with_analog.sv**

```systemverilog
module my_rtl_controller (
    input  logic clk,
    input  logic rst_n,
    
    // Analog signals (real type!)
    input  real  analog_input_from_sensor,
    output real  analog_output_to_actuator,
    
    // Your RTL control signals
    output logic [7:0] control_state
);

    // Behavioral model signals
    logic [7:0] adc_output;
    logic adc_valid;
    logic adc_start;
    logic dac_load;
    logic [7:0] dac_input;
    real dac_output;
    
    // ========================================
    // Instantiate ADC behavioral model
    // (Generated from your LTspice circuit)
    // ========================================
    my_analog_behavioral adc_inst (
        .clk(clk),
        .rst_n(rst_n),
        .start_conversion(adc_start),
        .analog_input(analog_input_from_sensor),
        .digital_output(adc_output),
        .conversion_done(adc_valid)
    );
    
    // ========================================
    // Your RTL digital logic
    // ========================================
    logic state;
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            adc_start <= 1'b0;
            control_state <= 8'b0;
            state <= 1'b0;
        end
        else begin
            case(state)
                1'b0: begin
                    // Start ADC conversion
                    adc_start <= 1'b1;
                    state <= 1'b1;
                end
                
                1'b1: begin
                    adc_start <= 1'b0;
                    
                    // Wait for ADC to finish
                    if (adc_valid) begin
                        // Process ADC result
                        control_state <= adc_output;
                        
                        // Do something with the data
                        if (adc_output > 128)
                            dac_input <= 8'hFF;
                        else
                            dac_input <= 8'h00;
                        
                        state <= 1'b0;
                    end
                end
            endcase
        end
    end
    
    // Optional DAC (standard behavioral model)
    dac_behavioral #(
        .RESOLUTION(8),
        .REF_VOLTAGE(1.8)
    ) dac_inst (
        .clk(clk),
        .rst_n(rst_n),
        .load_data(dac_load),
        .digital_input(dac_input),
        .analog_output(analog_output_to_actuator)
    );

endmodule
```

---

### Step 5: Create Testbench

**File: tb_integration_test.sv**

```systemverilog
`timescale 1ns/1ps

module tb_integration_test ();

    logic clk, rst_n;
    real analog_input;
    real analog_output;
    logic [7:0] control_state;
    
    // Instantiate your RTL with behavioral analog models
    my_rtl_controller uut (
        .clk(clk),
        .rst_n(rst_n),
        .analog_input_from_sensor(analog_input),
        .analog_output_to_actuator(analog_output),
        .control_state(control_state)
    );
    
    // Clock generation
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;  // 100MHz
    end
    
    // Reset
    initial begin
        rst_n = 1'b0;
        #100 rst_n = 1'b1;
    end
    
    // Stimulus - your actual test vectors
    initial begin
        analog_input = 0.0;
        #500;
        
        // Test 1: Low input
        analog_input = 0.5;
        #50000;  // Wait for processing
        
        $display("Test 1: Input=0.5V, Output=%d", control_state);
        
        // Test 2: Mid input
        analog_input = 0.9;
        #50000;
        
        $display("Test 2: Input=0.9V, Output=%d", control_state);
        
        // Test 3: High input
        analog_input = 1.8;
        #50000;
        
        $display("Test 3: Input=1.8V, Output=%d", control_state);
        
        #10000 $finish;
    end
    
    // Monitoring
    always @(posedge clk) begin
        $display("@%0t ns | Analog In: %f V | Digital Out: %d | Analog Out: %f V",
                 $time, analog_input, control_state, analog_output);
    end
    
    // Waveforms
    initial begin
        $dumpfile("integration_test.vcd");
        $dumpvars(0, tb_integration_test);
    end

endmodule
```

---

### Step 6: Compile and Verify

```bash
# Method 1: ModelSim
vlog -sv my_analog_behavioral.sv my_rtl_with_analog.sv tb_integration_test.sv
vsim work.tb_integration_test

# In ModelSim console:
run -all

# View waveforms: Check analog_input vs control_state for correctness


# Method 2: VCS (Synopsys)
vcs -sverilog my_analog_behavioral.sv my_rtl_with_analog.sv tb_integration_test.sv
./simv


# Method 3: Vivado (Xilinx)
# Add files to project
# Set tb_integration_test as testbench
# Launch simulation
```

---

## 🔍 Verification Checklist

After compilation, verify these in your simulation:

```
VERIFICATION CHECKLIST:

□ Simulation starts without errors
□ RTL clock is running (check clock signal in waveforms)
□ Reset is working (control_state = 0 after reset)
□ ADC starts conversion (adc_start pulse seen)
□ ADC completes (adc_valid pulse seen)
□ ADC output changes with analog input
□ Digital output matches expected conversion:
  - Input 0.0V → Digital 0
  - Input 0.9V → Digital ~127 (for 8-bit, 1.8V ref)
  - Input 1.8V → Digital 255
□ RTL responds to ADC data (control_state updates)
□ Waveforms look reasonable (no glitches, proper timing)
□ Test completes without errors ($finish executed)
```

**Where to check:**
- In ModelSim: Select signal name in waveform → Right-click → Select "Plot"
- For analog signals: Properties → Display format: "Real"

---

## 📂 Complete File Structure

After conversion, your project should look like:

```
my_project/
│
├── analog_circuits/
│   ├── my_analog_circuit.cir          ← Your LTspice design
│   └── my_analog_data.csv             ← Exported measurements
│
├── models/
│   ├── my_analog_behavioral.sv        ← Generated from converter
│   ├── dac_behavioral.sv              ← Standard DAC (if needed)
│   └── (other analog blocks)
│
├── rtl/
│   ├── my_rtl_with_analog.sv          ← Your RTL integrating analog
│   ├── controller.sv                  ← Your other RTL modules
│   └── ...
│
├── tb/
│   └── tb_integration_test.sv         ← Test harness
│
├── scripts/
│   ├── ltspice_converter.py           ← Provided converter tool
│   ├── compile.sh                     ← Compile script
│   └── run_sim.sh                     ← Run script
│
└── results/
    ├── integration_test.vcd           ← Waveforms (after sim)
    └── simulation.log                 ← Log file (after sim)
```

---

## 🚀 Fully Automated: Build Script

**File: auto_build.sh** (Linux/Mac) or **auto_build.bat** (Windows)

```bash
#!/bin/bash

echo "========================================="
echo "LTspice Analog + RTL Integration"
echo "========================================="
echo ""

# Step 1: Convert
echo "[1/4] Converting LTspice to behavioral model..."
python3 ltspice_converter.py my_analog_data.csv \
    --name my_analog_behavioral \
    --resolution 8 \
    --ref 1.8 \
    --timing 1000

if [ $? -ne 0 ]; then
    echo "ERROR: Conversion failed"
    exit 1
fi

echo ""

# Step 2: Compile
echo "[2/4] Compiling with ModelSim..."
vlog -sv my_analog_behavioral.sv my_rtl_with_analog.sv tb_integration_test.sv

if [ $? -ne 0 ]; then
    echo "ERROR: Compilation failed"
    exit 1
fi

echo ""

# Step 3: Simulate
echo "[3/4] Running simulation..."
vsim -c work.tb_integration_test -do "run -all; quit" -wlf sim.wlf

if [ $? -ne 0 ]; then
    echo "ERROR: Simulation failed"
    exit 1
fi

echo ""

# Step 4: Results
echo "[4/4] Simulation complete!"
echo ""
echo "RESULTS:"
echo "✓ Generated model: my_analog_behavioral.sv"
echo "✓ Simulation waveforms: integration_test.vcd"
echo ""
echo "To view waveforms:"
echo "  ModelSim: vsim -view sim.wlf"
echo "  GTKWave: gtkwave integration_test.vcd"
echo ""
echo "========================================="
```

Run:
```bash
chmod +x auto_build.sh
./auto_build.sh
```

---

## ⚠️ Common Issues & Solutions

### Issue 1: "Can't find my_analog_data.csv"
```
Error: FileNotFoundError: [Errno 2] No such file or directory: 'my_analog_data.csv'
```
**Solution:**
1. Export data from LTspice (GUI → Right-click plot → Export)
2. Save as CSV in same directory as converter script
3. Verify filename matches: `python ltspice_converter.py my_analog_data.csv`

### Issue 2: "Could not identify input/output columns"
```
Error: Could not identify input/output columns
Available columns: ['Time', 'V(in)', 'V(out)']
```
**Solution:**
- CSV column names must be in format `V(signal_name)`
- LTspice uses this format by default
- If not, rename columns: `V(in)` → `V(input)`, `V(out)` → `V(output)`

### Issue 3: Analog signals look like digital (0 or 1 only)
```
❌ In waveforms: V(analog_input) shows only 0 or 1
```
**Solution:**
- Right-click signal in waveform viewer
- Properties → Display format: "Real" or "Floating Point"
- ModelSim: Format → Real (Analog)

### Issue 4: ADC output doesn't change
```
Control_state stays 0 even though analog_input changes
```
**Solution:**
- Check if `adc_start` signal is being generated
- Verify `adc_valid` goes high after conversion
- Check CONVERSION_TIME isn't too long
- Add $display statements for debugging

### Issue 5: "Verilog-2005 construct (...parameters...)"
```
Compiler error about parameter syntax
```
**Solution:**
- Use `-sv` flag: `vlog -sv your_file.sv`
- Some simulators need `-sv2012` or `-systemverilog`

---

## 📊 Example: Comparing LTspice vs Behavioral Model

**Create comparison.py:**

```python
#!/usr/bin/env python3

import csv
import re

def compare_ltspice_vs_model(csv_file, model_output_file):
    """Compare LTspice measurements with behavioral model simulation results"""
    
    print("\n=== LTspice vs Behavioral Model Comparison ===\n")
    print(f"{'Input (V)':<12} {'LTspice (V)':<15} {'Model (V)':<15} {'Error':<12}")
    print("-" * 55)
    
    # Read LTspice data
    ltspice_data = {}
    with open(csv_file, 'r') as f:
        reader = csv.DictReader(f)
        for row in reader:
            try:
                v_in = float(row['V(input)'])
                v_out = float(row['V(output)'])
                ltspice_data[v_in] = v_out
            except:
                pass
    
    # Read model output from VCD
    model_data = parse_vcd(model_output_file)
    
    # Compare
    max_error = 0
    for v_in in sorted(ltspice_data.keys()):
        v_ltspice = ltspice_data[v_in]
        v_model = model_data.get(v_in, 0)
        error = abs(v_ltspice - v_model)
        max_error = max(max_error, error)
        
        print(f"{v_in:<12.3f} {v_ltspice:<15.6f} {v_model:<15.6f} {error:<12.9f}")
    
    print("-" * 55)
    print(f"\nMax Error: {max_error:.9f}")
    if max_error < 0.001:
        print("✓ EXCELLENT - Model matches LTspice")
    elif max_error < 0.01:
        print("✓ GOOD - Model closely matches LTspice")
    else:
        print("⚠ Check model - significant deviation")

if __name__ == "__main__":
    compare_ltspice_vs_model('my_analog_data.csv', 'integration_test.vcd')
```

---

## 🎯 Your Next Steps (In Order)

1. **Prepare LTspice circuit**
   - Open your_circuit.cir
   - Set up measurements you want to extract
   
2. **Export data**
   - Run simulation
   - Export as CSV
   
3. **Convert**
   - Run: `python ltspice_converter.py your_data.csv --name your_model`
   - Get: your_model.sv
   
4. **Integrate**
   - Copy your_model.sv to your project
   - Instantiate in your RTL testbench
   
5. **Verify**
   - Compile with `-sv` flag
   - Simulate
   - Check waveforms
   
6. **Iterate**
   - If behavior doesn't match, go back to Step 2
   - Increase measurement resolution in LTspice
   - Re-export and convert

---

## ✨ Pro Tips

**Tip 1: Extract More Data Points**
- In LTspice: Use finer step size in .dc sweep
- Example: `.dc Vin 0 1.8 0.01` (10mV steps instead of 100mV)
- More points = More accurate model

**Tip 2: Verify Generation**
```bash
# Check generated .sv file for correctness
cat my_analog_behavioral.sv | head -50

# Look for:
# - Correct module name
# - Correct parameters
# - Lookup table values reasonable
```

**Tip 3: Debug Simulations**
```systemverilog
// Add to your testbench
initial begin
    $monitor("@%0t | In:%f | Out:%d | Valid:%b",
             $time, analog_input, control_state, adc_valid);
end
```

**Tip 4: Speed Up Simulation**
- Reduce CONVERSION_TIME in converter
- Use realistic but not excessive timing
- Example: 1000ns is typical for ADC

---

## 📞 Quick Troubleshooting Matrix

| Symptom | Likely Cause | Fix |
|---------|-------------|-----|
| CSV not found | Wrong path | Check filename, run in correct directory |
| No columns identified | Wrong export format | Re-export from LTspice with correct naming |
| Model values all 0xFF | Reference voltage wrong | Check --ref parameter matches circuit |
| Output doesn't change | ADC not running | Check adc_start signal in waveforms |
| Slow simulation | Timing too long | Reduce --timing parameter |
| Compilation error | Missing -sv flag | Use: `vlog -sv` |
| Analog looks digital | Wrong display format | Right-click → Properties → Real |

---

## 📦 Files Provided in This Package

✅ **LTSPICE_TO_BEHAVIORAL_CONVERSION.md** - Theory and approaches
✅ **LTSPICE_WORKFLOW_PRACTICAL.md** - Step-by-step practical guide
✅ **ltspice_converter.py** - Automated conversion tool (READY TO USE!)
✅ **adc_behavioral.sv** - Standard ADC model
✅ **dac_behavioral.sv** - Standard DAC model
✅ **Other examples** - Reference implementations

---

## 🎓 What You've Built

You now have:
1. ✓ Behavioral model of your LTspice circuit
2. ✓ Integration with your RTL design
3. ✓ Mixed-signal simulation environment
4. ✓ Verification framework
5. ✓ Reusable conversion process

**This is exactly what Synopsys charges money for!** 💰

Now you can:
- ✓ Test your digital logic with realistic analog behavior
- ✓ Verify system-level functionality before silicon
- ✓ Iterate quickly on analog-digital interactions
- ✓ Deliver better products faster

---

**Good luck with your design!** 🚀

For questions, refer to the detailed guides or examine the provided examples.
