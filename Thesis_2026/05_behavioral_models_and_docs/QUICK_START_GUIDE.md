# Quick Reference: Compiling and Running Mixed-Signal Simulations

## Step-by-Step Integration

### Step 1: Prepare Your Files
```
Your RTL files (*.sv, *.verilog)
├── your_rtl_controller.sv
├── your_rtl_module1.sv
└── your_rtl_module2.sv

Analog behavioral models:
├── adc_behavioral.sv
├── dac_behavioral.sv
└── analog_block.sv

Testbench:
└── mixed_signal_integration_tb.sv
```

### Step 2: Compile Using ModelSim/Questa

**For RTL with Analog Blocks:**
```bash
vlog -sv adc_behavioral.sv dac_behavioral.sv
vlog -sv your_rtl_controller.sv your_rtl_module1.sv your_rtl_module2.sv
vlog -sv mixed_signal_integration_tb.sv
vsim work.mixed_signal_integration_tb -c -do "run -all; quit"
```

**For GUI simulation:**
```bash
vlog -sv *.sv
vsim work.mixed_signal_integration_tb
run -all
```

### Step 3: Compile Using VCS (Synopsys)

```bash
vcs -sverilog -full64 adc_behavioral.sv dac_behavioral.sv \
    your_rtl_controller.sv your_rtl_module1.sv \
    mixed_signal_integration_tb.sv
./simv
```

### Step 4: Compile Using Xcelium (Cadence)

```bash
xmvlog -sv adc_behavioral.sv dac_behavioral.sv your_rtl_*.sv mixed_signal_integration_tb.sv
xmsim work.mixed_signal_integration_tb
```

### Step 5: Compile Using Vivado (Xilinx)

```tcl
# In Vivado TCL console
read_verilog -sv adc_behavioral.sv
read_verilog -sv dac_behavioral.sv
read_verilog -sv your_rtl_*.sv
read_verilog -sv mixed_signal_integration_tb.sv
```

---

## Port Mapping Reference

### ADC Behavioral Model Ports

| Port | Type | Width | Description |
|------|------|-------|-------------|
| `clk` | input | 1 | Clock input |
| `rst_n` | input | 1 | Active-low reset |
| `start_conversion` | input | 1 | Pulse to start conversion |
| `analog_input` | input | real | Analog voltage input (0 to REF_VOLTAGE) |
| `digital_output` | output | [RESOLUTION-1:0] | Digital code output |
| `conversion_done` | output | 1 | Conversion complete flag |

**Default Parameters:**
- `RESOLUTION = 8` bits
- `REF_VOLTAGE = 1.8` V
- `CONVERSION_TIME = 1000` ns

### DAC Behavioral Model Ports

| Port | Type | Width | Description |
|------|------|-------|-------------|
| `clk` | input | 1 | Clock input |
| `rst_n` | input | 1 | Active-low reset |
| `load_data` | input | 1 | Pulse to latch data |
| `digital_input` | input | [RESOLUTION-1:0] | Digital code input |
| `analog_output` | output | real | Analog voltage output |

**Default Parameters:**
- `RESOLUTION = 8` bits
- `REF_VOLTAGE = 1.8` V
- `SETTLING_TIME = 500` ns

---

## Example Integration Patterns

### Pattern 1: ADC Only Integration

```systemverilog
// In your RTL testbench
adc_behavioral #(
    .RESOLUTION(12),
    .REF_VOLTAGE(3.3),
    .CONVERSION_TIME(2000)
) u_adc (
    .clk(sys_clk),
    .rst_n(sys_rst_n),
    .start_conversion(adc_start),
    .analog_input(sensor_signal),
    .digital_output(adc_data),
    .conversion_done(adc_ready)
);
```

### Pattern 2: DAC Only Integration

```systemverilog
// In your RTL testbench
dac_behavioral #(
    .RESOLUTION(10),
    .REF_VOLTAGE(5.0),
    .SETTLING_TIME(1000)
) u_dac (
    .clk(sys_clk),
    .rst_n(sys_rst_n),
    .load_data(dac_valid),
    .digital_input(dac_code),
    .analog_output(control_voltage)
);
```

### Pattern 3: ADC + DAC Chain

```systemverilog
// ADC reads sensor
adc_behavioral u_adc_in (.analog_input(sensor), ...);

// RTL processes data
always @(posedge clk) begin
    processed_code = adc_output >> 2;  // Shift right by 2
end

// DAC outputs result
dac_behavioral u_dac_out (.digital_input(processed_code), ...);
```

---

## Debugging Tips

### Enable Detailed Logging

```systemverilog
// Add to testbench
initial begin
    $dumpfile("simulation.vcd");
    $dumpvars(0, mixed_signal_integration_tb);
end
```

### View Analog Signals

```bash
# In ModelSim/Questa waveform viewer
# Right-click on analog_input signal → Properties
# Set display format to "Real" or "Floating Point"
```

### Print Debug Information

```systemverilog
always @(posedge adc_conversion_done) begin
    $display("ADC Result: %d (0x%02h) = %f V", 
             adc_output, adc_output, 
             real'(adc_output) * 1.8 / 256.0);
end
```

### Check Conversion Accuracy

```systemverilog
// Verify quantization
real expected_code = (analog_input / REF_VOLTAGE) * (2**RESOLUTION - 1);
assert (abs(adc_output - expected_code) <= 1) 
    else $error("ADC quantization error!");
```

---

## Common Issues and Solutions

### Issue 1: "real type not supported"
**Solution:** Add `-sv` flag to compilation command
```bash
vlog -sv your_file.sv
```

### Issue 2: ADC output doesn't update
**Solution:** Ensure `start_conversion` pulse is properly generated
```systemverilog
// Correct way (single cycle pulse)
always @(posedge clk)
    adc_start <= (state == CONV_STATE);

// Avoid: holding the signal high
// adc_start = 1'b1;  // Wrong - continuous high
```

### Issue 3: DAC output not settling
**Solution:** Check `SETTLING_TIME` parameter
```systemverilog
// Increase settling time for slow processes
dac_behavioral #(
    .SETTLING_TIME(5000)  // 5µs
) u_dac (...);
```

### Issue 4: Timing mismatches
**Solution:** Synchronize analog signals across clock domains
```systemverilog
// Add CDC synchronizer
always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        adc_start_sync <= 1'b0;
    else
        adc_start_sync <= adc_start_req;  // 2-FF synchronizer
end
```

---

## Performance Optimization

### Reduce Simulation Time
1. Increase `CONVERSION_TIME` only if necessary
2. Use shorter `SETTLING_TIME` for quick simulations
3. Reduce analog input resolution if precision not critical

### Reduce Memory Usage
1. Disable `$dumpvars` if waveform not needed
2. Use `$dumpvars(1, module_name)` to limit depth
3. Specify variable list instead of full hierarchy

---

## Verify Integration with Your RTL

1. **Create a simple test:** Generate known analog inputs
2. **Verify outputs:** Check ADC/DAC produce expected digital values
3. **Test edge cases:** 0V, REF_VOLTAGE, out-of-range inputs
4. **Check timing:** Ensure RTL respects conversion/settling times
5. **Validate with golden reference:** Compare against real hardware if available
