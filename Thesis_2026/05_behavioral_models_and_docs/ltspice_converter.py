#!/usr/bin/env python3
"""
LTspice to SystemVerilog Behavioral Model Converter
Complete tool to convert LTspice circuit measurements to RTL-compatible behavioral models

Usage:
    python ltspice_converter.py <csv_file> [options]
    
Examples:
    python ltspice_converter.py adc_data.csv --name adc_behavioral --resolution 8 --ref 1.8
    python ltspice_converter.py dac_data.csv --name dac_behavioral --output /models/
"""

import argparse
import csv
import sys
from pathlib import Path
from datetime import datetime

class LTspiceConverter:
    """Convert LTspice measurements to SystemVerilog behavioral models"""
    
    def __init__(self, csv_file, model_name="analog_behavioral", resolution=8, 
                 ref_voltage=1.8, timing=1000):
        self.csv_file = csv_file
        self.model_name = model_name
        self.resolution = resolution
        self.ref_voltage = ref_voltage
        self.timing = timing
        self.data = {'input': [], 'output': []}
        
    def read_ltspice_csv(self):
        """Read LTspice exported CSV file"""
        try:
            with open(self.csv_file, 'r') as f:
                reader = csv.DictReader(f)
                
                # Find column names (LTspice uses V(signal_name) format)
                if reader.fieldnames is None:
                    print("ERROR: Empty CSV file")
                    return False
                
                # Try to find input and output columns
                input_col = None
                output_col = None
                
                for col in reader.fieldnames:
                    if 'input' in col.lower() or col.lower().startswith('v('):
                        if input_col is None:
                            input_col = col
                    if 'output' in col.lower() or ('v(' in col.lower() and input_col != col):
                        output_col = col
                
                if input_col is None or output_col is None:
                    print(f"Available columns: {reader.fieldnames}")
                    print("ERROR: Could not identify input/output columns")
                    print("Use column names like 'V(input)' or 'V(output)' in LTspice export")
                    return False
                
                # Reset reader
                f.seek(0)
                reader = csv.DictReader(f)
                
                for row in reader:
                    try:
                        v_in = float(row[input_col])
                        v_out = float(row[output_col])
                        self.data['input'].append(v_in)
                        self.data['output'].append(v_out)
                    except (ValueError, KeyError):
                        continue
                
                if not self.data['input']:
                    print("ERROR: No valid data extracted")
                    return False
                
                print(f"✓ Read {len(self.data['input'])} data points")
                print(f"  Input column: {input_col}")
                print(f"  Output column: {output_col}")
                return True
                
        except FileNotFoundError:
            print(f"ERROR: File not found: {self.csv_file}")
            return False
        except Exception as e:
            print(f"ERROR: {e}")
            return False
    
    def analyze_behavior(self):
        """Analyze circuit behavior from measurements"""
        if not self.data['input']:
            return None
        
        v_in = self.data['input']
        v_out = self.data['output']
        
        min_in = min(v_in)
        max_in = max(v_in)
        min_out = min(v_out)
        max_out = max(v_out)
        
        # Linear fit
        if max_in != min_in:
            gain = (max_out - min_out) / (max_in - min_in)
            offset = min_out - (min_in * gain)
        else:
            gain = 1.0
            offset = 0.0
        
        # Check linearity
        errors = []
        for i, (x, y) in enumerate(zip(v_in, v_out)):
            predicted = x * gain + offset
            error = abs(y - predicted)
            errors.append(error)
        
        max_error = max(errors) if errors else 0
        
        analysis = {
            'gain': gain,
            'offset': offset,
            'min_in': min_in,
            'max_in': max_in,
            'min_out': min_out,
            'max_out': max_out,
            'max_linearity_error': max_error,
            'num_points': len(v_in)
        }
        
        return analysis
    
    def print_analysis(self, analysis):
        """Print analysis results"""
        print("\n=== Circuit Analysis ===")
        print(f"Input Range:  {analysis['min_in']:.4f} V to {analysis['max_in']:.4f} V")
        print(f"Output Range: {analysis['min_out']:.6f} V to {analysis['max_out']:.6f} V")
        print(f"Gain:         {analysis['gain']:.6f}")
        print(f"Offset:       {analysis['offset']:.6f}")
        print(f"Linearity:    Max error = {analysis['max_linearity_error']:.9f}")
        print(f"Data Points:  {analysis['num_points']}")
        
        if analysis['max_linearity_error'] < 0.001:
            print("Linearity: ✓ EXCELLENT (< 0.1%)")
        elif analysis['max_linearity_error'] < 0.01:
            print("Linearity: ✓ GOOD (< 1%)")
        else:
            print("Linearity: ⚠ NON-LINEAR (> 1%)")
    
    def create_lookup_table(self):
        """Create lookup table for quantized output"""
        v_in = self.data['input']
        v_out = self.data['output']
        
        # Create LUT with 2^resolution entries
        lut_size = 2 ** self.resolution
        lut = []
        
        for i in range(lut_size):
            # Map index to input voltage range
            v_test = i * self.ref_voltage / (lut_size - 1)
            
            # Find nearest data points
            output_val = 0
            if v_test <= v_in[0]:
                output_val = v_out[0]
            elif v_test >= v_in[-1]:
                output_val = v_out[-1]
            else:
                # Linear interpolation
                for j in range(len(v_in) - 1):
                    if v_in[j] <= v_test <= v_in[j+1]:
                        t = (v_test - v_in[j]) / (v_in[j+1] - v_in[j]) if v_in[j+1] != v_in[j] else 0
                        output_val = v_out[j] + t * (v_out[j+1] - v_out[j])
                        break
            
            # Quantize output
            quantized = int((output_val / self.ref_voltage) * (lut_size - 1) + 0.5)
            quantized = max(0, min(lut_size - 1, quantized))
            lut.append(quantized)
        
        return lut
    
    def generate_systemverilog(self, lut, analysis):
        """Generate SystemVerilog behavioral model"""
        
        sv_code = f'''// Auto-Generated ADC/DAC Behavioral Model from LTspice
// Generated: {datetime.now().strftime("%Y-%m-%d %H:%M:%S")}
// Circuit Analysis:
//   - Gain: {analysis['gain']:.6f}
//   - Offset: {analysis['offset']:.6f}
//   - Linearity Error: {analysis['max_linearity_error']:.9f}
//   - Data Points: {analysis['num_points']}

`timescale 1ns/1ps

module {self.model_name} #(
    parameter real REF_VOLTAGE = {self.ref_voltage},
    parameter RESOLUTION = {self.resolution},
    parameter CONVERSION_TIME = {self.timing}
) (
    input  logic clk,
    input  logic rst_n,
    input  logic start_conversion,
    input  real  analog_input,
    output logic [RESOLUTION-1:0] digital_output,
    output logic conversion_done
);

    localparam integer MAX_CODE = (1 << RESOLUTION) - 1;
    
    // Lookup table from LTspice measurements
    // Maps input voltage codes to output voltage codes
    logic [RESOLUTION-1:0] lookup_table [0:MAX_CODE] = '{{
'''
        
        # Add lookup table entries
        for i, code in enumerate(lut):
            if i % 16 == 0:
                sv_code += "\n        "
            if i == len(lut) - 1:
                sv_code += f"{RESOLUTION}'d{code}"
            else:
                sv_code += f"{RESOLUTION}'d{code}, "
        
        sv_code += f'''
    }};
    
    // Circuit characteristics (from LTspice analysis)
    parameter real GAIN = {analysis['gain']};
    parameter real OFFSET = {analysis['offset']};
    parameter real MIN_IN = {analysis['min_in']};
    parameter real MAX_IN = {analysis['max_in']};
    
    logic [RESOLUTION-1:0] converted_value;
    
    // Conversion function: converts analog voltage to digital code
    function automatic logic [RESOLUTION-1:0] analog_to_digital(real v);
        real clamped_v;
        real normalized;
        int index;
        
        // Clamp to valid input range
        clamped_v = (v > REF_VOLTAGE) ? REF_VOLTAGE : 
                   (v < 0) ? 0 : v;
        
        // Normalize to lookup table index
        normalized = (clamped_v / REF_VOLTAGE) * real'(MAX_CODE);
        index = $rtoi(normalized + 0.5);
        
        // Bound check
        index = (index > MAX_CODE) ? MAX_CODE : (index < 0) ? 0 : index;
        
        // Return lookup table value
        return lookup_table[index];
    endfunction
    
    // Main behavioral model
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            digital_output <= '0;
            conversion_done <= 1'b0;
        end
        else if (start_conversion) begin
            // Simulate conversion/settling delay
            #(CONVERSION_TIME);
            
            // Perform conversion using lookup table
            digital_output <= analog_to_digital(analog_input);
            conversion_done <= 1'b1;
        end
        else begin
            conversion_done <= 1'b0;
        end
    end

    // Optional: Enable debug output
    // initial begin
    //     $monitor("@%0t | Input: %f V | Output: %d (0x%x)",
    //              $time, analog_input, digital_output, digital_output);
    // end

endmodule
'''
        return sv_code
    
    def save_model(self, sv_code, output_dir=None):
        """Save SystemVerilog model to file"""
        if output_dir is None:
            output_file = f"{self.model_name}.sv"
        else:
            output_dir = Path(output_dir)
            output_dir.mkdir(parents=True, exist_ok=True)
            output_file = output_dir / f"{self.model_name}.sv"
        
        with open(output_file, 'w') as f:
            f.write(sv_code)
        
        print(f"\n✓ Generated: {output_file}")
        print(f"  Module name: {self.model_name}")
        print(f"  Resolution: {self.resolution}-bit")
        print(f"  Reference: {self.ref_voltage}V")
        return output_file
    
    def generate_testbench(self, output_dir=None):
        """Generate verification testbench"""
        
        tb_code = f'''// Testbench to verify {self.model_name}
// Compare behavioral model against LTspice measurements

`timescale 1ns/1ps

module tb_{self.model_name} ();

    logic clk, rst_n;
    logic start_conversion;
    logic conversion_done;
    real analog_input;
    logic [{self.resolution-1}:0] digital_output;
    
    // Instantiate behavioral model
    {self.model_name} u_dut (
        .clk(clk),
        .rst_n(rst_n),
        .start_conversion(start_conversion),
        .analog_input(analog_input),
        .digital_output(digital_output),
        .conversion_done(conversion_done)
    );
    
    // Clock generation (100 MHz)
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end
    
    // Reset
    initial begin
        rst_n = 1'b0;
        #100 rst_n = 1'b1;
    end
    
    // Test stimulus
    initial begin
        start_conversion = 1'b0;
        analog_input = 0.0;
        #200;
        
        // Test sweep
        $display("=== {self.model_name} Verification ===\\n");
        $display("Voltage(V)\\t Digital(Dec)\\t Hex");
        $display("-" * 40);
        
        for (real v = 0.0; v <= {self.ref_voltage}; v += {self.ref_voltage}/10.0) begin
            analog_input = v;
            start_conversion = 1'b1;
            @(posedge clk);
            start_conversion = 1'b0;
            
            @(posedge conversion_done);
            $display("%0.3f\\t\\t%d\\t\\t0x%x", v, digital_output, digital_output);
            #5000;
        end
        
        $display("\\n✓ Test complete");
        $finish;
    end
    
    // Waveform dump
    initial begin
        $dumpfile("{self.model_name}_tb.vcd");
        $dumpvars(0, tb_{self.model_name});
    end

endmodule
'''
        
        if output_dir is None:
            tb_file = f"tb_{self.model_name}.sv"
        else:
            output_dir = Path(output_dir)
            tb_file = output_dir / f"tb_{self.model_name}.sv"
        
        with open(tb_file, 'w') as f:
            f.write(tb_code)
        
        print(f"✓ Generated testbench: {tb_file}")
        return tb_file

def main():
    parser = argparse.ArgumentParser(
        description="Convert LTspice measurements to SystemVerilog behavioral models",
        epilog="Example: python ltspice_converter.py adc_data.csv --name my_adc --resolution 8 --ref 1.8"
    )
    
    parser.add_argument('csv_file', help='LTspice exported CSV file')
    parser.add_argument('--name', default='behavioral_model', help='Module name (default: behavioral_model)')
    parser.add_argument('--resolution', type=int, default=8, help='Bit resolution (default: 8)')
    parser.add_argument('--ref', type=float, default=1.8, help='Reference voltage (default: 1.8)')
    parser.add_argument('--timing', type=int, default=1000, help='Conversion time in ns (default: 1000)')
    parser.add_argument('--output', help='Output directory for generated files')
    parser.add_argument('--testbench', action='store_true', help='Generate testbench')
    
    args = parser.parse_args()
    
    print("\n╔════════════════════════════════════════════════════════╗")
    print("║   LTspice to SystemVerilog Behavioral Model Converter   ║")
    print("╚════════════════════════════════════════════════════════╝\n")
    
    # Create converter
    converter = LTspiceConverter(
        args.csv_file,
        model_name=args.name,
        resolution=args.resolution,
        ref_voltage=args.ref,
        timing=args.timing
    )
    
    # Read data
    print("Reading LTspice data...")
    if not converter.read_ltspice_csv():
        sys.exit(1)
    
    # Analyze
    print("\nAnalyzing circuit behavior...")
    analysis = converter.analyze_behavior()
    converter.print_analysis(analysis)
    
    # Create LUT
    print("\nGenerating lookup table...")
    lut = converter.create_lookup_table()
    print(f"✓ Created {len(lut)}-entry lookup table")
    
    # Generate SystemVerilog
    print("\nGenerating SystemVerilog model...")
    sv_code = converter.generate_systemverilog(lut, analysis)
    sv_file = converter.save_model(sv_code, args.output)
    
    # Generate testbench if requested
    if args.testbench:
        print("\nGenerating testbench...")
        tb_file = converter.generate_testbench(args.output)
    
    print("\n" + "="*60)
    print("✓ CONVERSION COMPLETE")
    print("="*60)
    print("\nNext steps:")
    print("1. Copy the generated .sv file to your RTL project")
    print("2. Instantiate the module in your testbench")
    print("3. Connect analog_input and digital_output signals")
    print("4. Run simulation")
    
    if args.testbench:
        print(f"\nOr run the testbench:")
        print(f"  vlog -sv {sv_file} {tb_file}")
        print(f"  vsim work.tb_{args.name}")

if __name__ == "__main__":
    main()
