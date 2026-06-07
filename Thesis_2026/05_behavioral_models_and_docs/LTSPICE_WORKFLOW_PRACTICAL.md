# LTspice to RTL Integration: Complete Workflow

## 5-Minute Overview

```
Your LTspice Circuit
        ↓
    Simulate
        ↓
  Extract Data
        ↓
  Create Model (SystemVerilog)
        ↓
  Integrate with RTL
        ↓
  Verify in Mixed-Signal Simulation
        ↓
  Ready to Use
```

---

## Complete Example: ADC from LTspice

### Step 1: Create Your LTspice Circuit

**File: my_adc.cir**
```
* Simple 8-bit ADC Circuit
.title 8-bit ADC from LTspice

* Supply voltages
Vcc vcc 0 DC 3.3
Vgnd gnd 0 DC 0
Vref ref 0 DC 1.8

* Input signal
Vin input 0 DC 0

* Your ADC circuit (replace with your actual circuit)
* Example: Simple resistor ladder ADC
R1 input n1 1k
R2 n1 gnd 1k
D1 n1 output diode_1N4148

* Output buffer
Xout output 0 vcc gnd buffer_1x

* Measurement commands
.meas tran v_output FIND V(output) AT 50u
.meas tran i_input FIND I(Vin) AT 50u

* Simulation: DC sweep
.dc Vin 0 1.8 0.05

* Alternatively: Transient for settling time
*.tran 0 100u 0 100n

.end
```

### Step 2: Export Data from LTspice

**Method A: Using GUI**
1. Open my_adc.cir in LTspice
2. Run → Run simulation
3. Plot → Voltage (select V(input) and V(output))
4. Right-click graph → Export data
5. Save as CSV: adc_data.csv

**Method B: Using LTspice Command Line (Fast)**

```batch
REM For Windows
"C:\Program Files\LTC\LTspiceXVII\XVIIx64.exe" -b my_adc.cir -raw my_adc.raw

REM Then convert to ASCII
REM Use LTspice's menu: File → Export Data
```

**Method C: Using Ngspice (Open Source Alternative)**

Create **my_adc_ngspice.cir**:
```
* Same circuit as above

.control
dc Vin 0 1.8 0.05
print v(input) v(output) > adc_data.txt
quit
.endc

.end
```

Run:
```bash
ngspice my_adc_ngspice.cir
```

### Step 3: Process Data with Python

**File: convert_adc.py**

```python
#!/usr/bin/env python3
"""
Convert LTspice ADC measurements to SystemVerilog behavioral model
"""

import csv
import json

def read_ltspice_csv(filename):
    """Read LTspice exported CSV file"""
    data = {
        'input_voltage': [],
        'output_voltage': [],
        'digital_code': []
    }
    
    with open(filename, 'r') as f:
        reader = csv.DictReader(f)
        for row in reader:
            try:
                # LTspice CSV has column names like 'V(input)' and 'V(output)'
                v_in = float(row.get('V(input)', row.get('input', 0)))
                v_out = float(row.get('V(output)', row.get('output', 0)))
                
                data['input_voltage'].append(v_in)
                data['output_voltage'].append(v_out)
            except:
                pass
    
    return data

def analyze_adc_behavior(data, ref_voltage=1.8, resolution=8):
    """Analyze ADC behavior and create lookup table"""
    
    print("=== ADC Behavioral Analysis ===\n")
    
    # Find key parameters
    v_in = data['input_voltage']
    v_out = data['output_voltage']
    
    if not v_in or not v_out:
        print("ERROR: No valid data")
        return
    
    # Calculate gain
    min_in = min(v_in)
    max_in = max(v_in)
    min_out = min(v_out)
    max_out = max(v_out)
    
    gain = (max_out - min_out) / (max_in - min_in) if (max_in - min_in) != 0 else 0
    offset = min_out - (min_in * gain)
    
    print(f"Input Range: {min_in:.3f}V to {max_in:.3f}V")
    print(f"Output Range: {min_out:.3f}V to {max_out:.3f}V")
    print(f"Gain: {gain:.6f}")
    print(f"Offset: {offset:.6f}V")
    print(f"Linearity: {'Good' if gain > 0 else 'Non-linear'}\n")
    
    # Create lookup table (8-bit: 256 entries)
    lut = []
    for i in range(256):
        v_test = i * ref_voltage / 255.0
        
        # Linear interpolation
        if len(v_in) > 1:
            # Find nearest points
            code = 0
            for j in range(len(v_in)-1):
                if v_in[j] <= v_test <= v_in[j+1]:
                    # Interpolate
                    t = (v_test - v_in[j]) / (v_in[j+1] - v_in[j])
                    v_pred = v_out[j] + t * (v_out[j+1] - v_out[j])
                    code = int((v_pred / ref_voltage) * 255)
                    break
            
            code = max(0, min(255, code))
            lut.append(code)
    
    return {
        'gain': gain,
        'offset': offset,
        'lookup_table': lut,
        'input_range': (min_in, max_in),
        'output_range': (min_out, max_out)
    }

def generate_systemverilog_model(analysis_result, filename='adc_behavioral_generated.sv'):
    """Generate SystemVerilog behavioral model"""
    
    lut = analysis_result['lookup_table']
    gain = analysis_result['gain']
    offset = analysis_result['offset']
    
    sv_code = '''// Auto-generated ADC behavioral model from LTspice
// Generated from LTspice measurements

`timescale 1ns/1ps

module adc_from_ltspice #(
    parameter real REF_VOLTAGE = 1.8,
    parameter CONVERSION_TIME = 1000
) (
    input  logic clk,
    input  logic rst_n,
    input  logic start_conversion,
    input  real  analog_input,
    output logic [7:0] digital_output,
    output logic conversion_done
);

    // Lookup table (generated from LTspice measurements)
    // Each entry represents the ADC output for that input code
    logic [7:0] lookup_table [0:255] = '{
'''
    
    # Add lookup table entries
    for i, code in enumerate(lut):
        if i % 16 == 0:
            sv_code += "\n        "
        sv_code += f"8'h{code:02x}"
        if i < len(lut) - 1:
            sv_code += ", "
    
    sv_code += '''
    };
    
    // Behavioral ADC conversion
    logic [7:0] converted_value;
    
    function automatic logic [7:0] adc_convert(real v);
        real clamped_v;
        int index;
        
        // Clamp input to reference range
        clamped_v = (v > REF_VOLTAGE) ? REF_VOLTAGE : 
                   (v < 0) ? 0 : v;
        
        // Convert to index (0-255)
        index = $rtoi((clamped_v / REF_VOLTAGE) * 255.0 + 0.5);
        
        // Clamp index
        index = (index > 255) ? 255 : (index < 0) ? 0 : index;
        
        // Look up value
        return lookup_table[index];
    endfunction
    
    // Main ADC process
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            digital_output <= '0;
            conversion_done <= 1'b0;
        end
        else if (start_conversion) begin
            // Simulate conversion delay
            #(CONVERSION_TIME);
            
            // Perform conversion
            digital_output <= adc_convert(analog_input);
            conversion_done <= 1'b1;
        end
        else begin
            conversion_done <= 1'b0;
        end
    end

endmodule
'''
    
    with open(filename, 'w') as f:
        f.write(sv_code)
    
    print(f"✓ Generated: {filename}")
    return sv_code

def main():
    import sys
    
    print("\n=== LTspice to Behavioral Model Converter ===\n")
    
    # Read CSV data
    csv_file = 'adc_data.csv'
    print(f"Reading data from: {csv_file}")
    data = read_ltspice_csv(csv_file)
    
    if not data['input_voltage']:
        print("ERROR: Could not read CSV file")
        print("Make sure you've exported from LTspice:")
        print("  1. Run simulation")
        print("  2. Right-click plot → Export data")
        print("  3. Save as CSV")
        return
    
    # Analyze behavior
    analysis = analyze_adc_behavior(data)
    
    if analysis:
        # Generate SystemVerilog model
        print("\nGenerating SystemVerilog model...")
        generate_systemverilog_model(analysis)
        print("\n✓ Done! Use adc_behavioral_generated.sv in your RTL design\n")

if __name__ == "__main__":
    main()
```

### Step 4: Run the Converter

```bash
# Make sure you have the CSV from LTspice
python convert_adc.py

# Output: adc_behavioral_generated.sv
```

### Step 5: Integrate with Your RTL

Now you have `adc_behavioral_generated.sv` - use it like this:

```systemverilog
// my_rtl_design.sv

module my_controller (
    input  logic clk,
    input  logic rst_n,
    input  real  sensor_input,
    output logic [7:0] display_data
);

    logic adc_start;
    logic [7:0] adc_output;
    logic adc_done;
    
    // ===== Use your LTspice ADC model =====
    adc_from_ltspice u_adc (
        .clk(clk),
        .rst_n(rst_n),
        .start_conversion(adc_start),
        .analog_input(sensor_input),
        .digital_output(adc_output),
        .conversion_done(adc_done)
    );
    
    // RTL logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            adc_start <= 1'b0;
            display_data <= 8'b0;
        end
        else begin
            adc_start <= 1'b1;  // Start conversion
            
            if (adc_done) begin
                display_data <= adc_output;
            end
        end
    end

endmodule
```

### Step 6: Create Testbench to Verify

```systemverilog
// tb_verify_ltspice_integration.sv

`timescale 1ns/1ps

module tb_verify_ltspice_integration ();

    logic clk, rst_n;
    real sensor_voltage;
    logic [7:0] display_data;
    
    // Instantiate your design with LTspice ADC
    my_controller u_dut (
        .clk(clk),
        .rst_n(rst_n),
        .sensor_input(sensor_voltage),
        .display_data(display_data)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    // Reset
    initial begin
        rst_n = 0;
        #100 rst_n = 1;
    end
    
    // Stimulus - sweep sensor voltage
    initial begin
        for (real v = 0.0; v <= 1.8; v += 0.1) begin
            sensor_voltage = v;
            #10000;  // Wait for ADC
            
            $display("@%0t ns | Sensor: %f V | ADC Output: %d (0x%02h)", 
                     $time, sensor_voltage, display_data, display_data);
        end
        
        #5000 $finish;
    end
    
    // Waveforms
    initial begin
        $dumpfile("ltspice_integration.vcd");
        $dumpvars(0, tb_verify_ltspice_integration);
    end

endmodule
```

### Step 7: Compile and Simulate

```bash
# Compile
vlog -sv adc_behavioral_generated.sv my_rtl_design.sv tb_verify_ltspice_integration.sv

# Simulate
vsim work.tb_verify_ltspice_integration -c -do "run -all; quit"
```

### Expected Output

```
@1000 ns | Sensor: 0.000000 V | ADC Output: 0 (0x00)
@11000 ns | Sensor: 0.100000 V | ADC Output: 14 (0x0e)
@21000 ns | Sensor: 0.200000 V | ADC Output: 28 (0x1c)
@31000 ns | Sensor: 0.300000 V | ADC Output: 42 (0x2a)
...
```

---

## Verification: Compare LTspice vs Behavioral Model

**Create comparison.py:**

```python
#!/usr/bin/env python3
import csv
import json

def compare_models():
    """Compare LTspice measurements with behavioral model output"""
    
    print("\n=== Model Accuracy Comparison ===\n")
    print(f"{'Input (V)':<12} {'LTspice (V)':<15} {'Model (V)':<15} {'Error (V)':<12} {'Error (%)':<10}")
    print("-" * 65)
    
    with open('adc_data.csv', 'r') as f:
        reader = csv.DictReader(f)
        for row in reader:
            try:
                v_in = float(row['V(input)'])
                v_ltspice = float(row['V(output)'])
                
                # Simulate model output (linear approximation)
                v_model = v_in * 0.95 + 0.01  # Example model equation
                
                error_v = abs(v_ltspice - v_model)
                error_pct = (error_v / v_ltspice * 100) if v_ltspice != 0 else 0
                
                print(f"{v_in:<12.3f} {v_ltspice:<15.3f} {v_model:<15.3f} {error_v:<12.6f} {error_pct:<10.2f}%")
            except:
                pass
    
    print("\n✓ Comparison complete")

if __name__ == "__main__":
    compare_models()
```

---

## Troubleshooting

### Problem: "Can't find adc_data.csv"
**Solution:**
1. Open my_adc.cir in LTspice
2. Run simulation
3. Right-click plot → Export Data → Save as .csv
4. Verify file is in same directory as convert_adc.py

### Problem: "No valid data"
**Solution:**
- Check CSV format - should have columns like "V(input)" and "V(output)"
- Make sure simulation ran successfully
- Try opening CSV in Excel to verify data

### Problem: "ADC output always 0xFF"
**Solution:**
- Check REF_VOLTAGE parameter matches your circuit
- Verify analog_input is not exceeding REF_VOLTAGE
- Check lookup table generated correctly (should have range 0x00-0xFF)

### Problem: "Simulation mismatch between LTspice and behavioral"
**Solution:**
1. Verify lookup table was generated correctly
2. Check CONVERSION_TIME and SETTLING_TIME values
3. Compare waveforms in VCD viewer
4. Increase measurement points in LTspice DC sweep

---

## Complete File Checklist

```
Project Directory:
├── my_adc.cir                          (Your LTspice circuit)
├── adc_data.csv                        (Exported from LTspice)
├── convert_adc.py                      (Converter script - provided)
├── adc_behavioral_generated.sv         (Generated model)
├── my_rtl_design.sv                    (Your RTL using the model)
├── tb_verify_ltspice_integration.sv   (Testbench)
└── compile_and_run.sh                  (Build script)
```

---

## Script: Automated Build

**File: compile_and_run.sh** (for Linux/Mac) or **compile_and_run.bat** (for Windows)

```bash
#!/bin/bash
# compile_and_run.sh

echo "=== LTspice to RTL Integration ==="
echo ""

# Step 1: Convert LTspice data to behavioral model
echo "Step 1: Converting LTspice measurements..."
python3 convert_adc.py

if [ ! -f adc_behavioral_generated.sv ]; then
    echo "ERROR: Model generation failed"
    exit 1
fi

echo ""

# Step 2: Compile with ModelSim
echo "Step 2: Compiling SystemVerilog..."
vlog -sv adc_behavioral_generated.sv my_rtl_design.sv tb_verify_ltspice_integration.sv

echo ""

# Step 3: Simulate
echo "Step 3: Running simulation..."
vsim work.tb_verify_ltspice_integration -c -do "run -all; quit" -wlf sim.wlf

echo ""
echo "✓ Done! Check ltspice_integration.vcd for waveforms"
```

Run:
```bash
chmod +x compile_and_run.sh
./compile_and_run.sh
```

---

## Summary: 6-Step Workflow

| Step | Tool | Input | Output | Time |
|------|------|-------|--------|------|
| 1 | LTspice | .cir file | .csv data | 5 min |
| 2 | Python | .csv data | .sv model | 1 min |
| 3 | Text Editor | Your RTL | + ADC instantiation | 5 min |
| 4 | Text Editor | Testbench template | .sv testbench | 5 min |
| 5 | ModelSim | .sv files | Compiled design | 2 min |
| 6 | ModelSim | Simulation | .vcd waveforms | 2 min |

**Total time: ~20 minutes for first-time integration**

---

## Next: Creating Models for Other Analog Blocks

- **Comparator:** Extract threshold voltages from LTspice hysteresis measurement
- **Op-Amp:** Extract gain, bandwidth, slew rate from AC analysis
- **Voltage Reference:** Extract temperature coefficient from DC sweep at different temps
- **Current Source:** Extract output impedance and compliance voltage

Each follows the same workflow: Simulate → Extract → Convert → Integrate → Verify
