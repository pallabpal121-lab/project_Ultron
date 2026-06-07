# Analog Block Behavioral RTL Integration Guide

## Overview

You now have a complete behavioral RTL model of your `asic_analog.asc` LTspice circuit that integrates seamlessly with your SystemVerilog RTL design.

## What Was Generated

### 1. **asic_analog_behavioral_v2.sv** - Main Behavioral Module
- Implements the full analog circuit behavior as an RTL-compatible module
- Uses `real` (analog) signals for voltage representation  
- Parameterized gain stages matching your op-amp feedback network
- Input/output nodes mapped directly from the LTspice netlist

### 2. **tb_asic_analog_behavioral.sv** - Verification Testbench
- Complete test suite demonstrating the module's functionality
- Tests ramp inputs, channel sweeps, and pulsed signals
- Generates VCD waveform output for viewing

### 3. **asic_analog_node_mapping.md** - Circuit Documentation
- Complete I/O node mapping from LTspice → RTL
- Pin definitions and behavioral specifications

---

## Circuit Architecture (from LTspice Netlist)

### Input Side
- **8-Channel Multiplexer**: Selects one of 8 PWL sensor inputs via NMOS switches (M1-M8)
  - Inputs: N005, N010, N012, N014, N019, N025, N027, N029
  - Control: Pulse sources V9-V16 (internal switching signals)
  - Output: Shared node N006/N020

### Analog Processing
- **Input Buffer Stage**: 10kΩ load resistors provide impedance matching (R1, R2)
- **Op-Amp Stages**: Two identical universal op-amps (U1, U2)
  - Feedback network: R8=10k, R4=100k → Gain ≈ 2x
  - Supply: VDD = 5V
  - Frequency response: GBW=10MHz

### Output Side
- **Out_U2**: Node N002 (op-amp U2 output)
- **Out_U1**: Node N022 (op-amp U1 output)

---

## Module Interface

```systemverilog
module asic_analog_behavioral_v2 #(
    parameter int NUM_CHANNELS = 8,
    parameter real VDD = 5.0,
    parameter real GAIN_U1 = 2.0,
    parameter real GAIN_U2 = 2.0,
    parameter int CONVERSION_DELAY_NS = 100
) (
    input  logic                    clk,
    input  logic                    rst_n,
    input  real                     analog_in[NUM_CHANNELS-1:0],
    input  logic [2:0]              channel_select,
    output real                     out_u2,
    output real                     out_u1,
    output logic                    valid
);
```

### Ports

| Port | Type | Width | Description |
|------|------|-------|-------------|
| `clk` | Input | 1 | System clock |
| `rst_n` | Input | 1 | Active-low reset |
| `analog_in` | Input | 8x real | 8-channel analog inputs (V) |
| `channel_select` | Input | 3 bits | Channel mux select (0-7) |
| `out_u2` | Output | real | Op-amp U2 output (V) |
| `out_u1` | Output | real | Op-amp U1 output (V) |
| `valid` | Output | 1 | Output valid flag |

### Parameters

| Parameter | Default | Description |
|-----------|---------|-------------|
| `NUM_CHANNELS` | 8 | Number of input channels |
| `VDD` | 5.0 | Supply voltage (V) |
| `GAIN_U1` | 2.0 | Op-amp U1 gain |
| `GAIN_U2` | 2.0 | Op-amp U2 gain |
| `CONVERSION_DELAY_NS` | 100 | Settling delay (ns) |

---

## RTL Integration Example

### Basic Instantiation

```systemverilog
// In your top-level RTL module
asic_analog_behavioral_v2 #(
    .VDD(5.0),
    .GAIN_U1(2.0),
    .GAIN_U2(2.0),
    .CONVERSION_DELAY_NS(100)
) u_analog_block (
    .clk(sys_clk),
    .rst_n(sys_rst_n),
    .analog_in(sensor_inputs),      // 8x real-valued sensor signals
    .channel_select(mux_control),   // 3-bit channel select from RTL
    .out_u2(analog_out_stage2),
    .out_u1(analog_out_stage1),
    .valid(analog_valid)
);
```

### Example: ADC Interface

If you have ADC converters that digitize the analog outputs:

```systemverilog
// Convert analog outputs to digital
always @(posedge clk) begin
    if (analog_valid) begin
        // Assuming 12-bit ADC with 5V reference
        digital_out_u2 <= real_to_digital(analog_out_u2, 12, 5.0);
        digital_out_u1 <= real_to_digital(analog_out_u1, 12, 5.0);
        digital_valid <= 1'b1;
    end
end
```

### Digital DUT Integration Example

The file `asic_mixed_signal_top.sv` shows one possible integration strategy for your
`asic_16_sensor_dut.txt` digital DUT.

Key points:
- The digital ASIC outputs `sensor_sel[15:0]` and `pwm_out[3:0]` at the top level.
- A behavioral wrapper can decode `sensor_sel` into a compact analog channel index.
- The analog block is instantiated alongside the digital DUT in the same top-level harness.
- `sensor_sel[15:0]` and `mode_in` are fed into the analog block to select the active sensors.
- The analog outputs `out_u2` and `out_u1` are digitized by flash ADC behavioral models.
- The flash ADC results are packed into a 32-bit payload and routed back into the ASIC as `digital_data`.

This integration demonstrates a mixed-signal feedback path where:
- the ASIC generates `sensor_sel`
- the analog block processes the selected sensors
- the analog results are converted into digital data
- that data is reused by the same ASIC through its existing `digital_data` input

The wrapper in `asic_mixed_signal_top.sv` is therefore more than just monitoring: it
behaves as a mixed-signal bridge between the ASIC's sensor selection and its digital data path.

### Sensor Data File Integration

The updated testbench `tb_asic_mixed_signal_top.sv` supports loading a 16-channel sensor data file
called `sensor_data_example.txt` by default. Each line should contain 16 real-valued analog samples
for `analog_in[0]` through `analog_in[15]`.

To use your own sensor data from:

`C:/Users/palla/OneDrive/Desktop/Thesis/sensor data`

copy the file into your Vivado project directory or update the `sensor_data_file` string in
`tb_asic_mixed_signal_top.sv` to the absolute path of your file.

### Example: Analog Signal Generator (Test Input)

```systemverilog
// Generate test analog signals for behavioral simulation
initial begin
    // Initialize input channels
    for (int ch = 0; ch < 8; ch++) begin
        sensor_inputs[ch] = 0.0;
    end
    
    // Simulate channel 0 with a ramp from 0 to 2.5V
    for (real v = 0.0; v <= 2.5; v += 0.05) begin
        sensor_inputs[0] = v;
        mux_control = 3'h0;
        #100;  // 100ns sampling
    end
end
```

---

## Simulation / Verification

### Running with ModelSim

```bash
# Compile the module and testbench
vlog -sv asic_analog_behavioral_v2.sv tb_asic_analog_behavioral.sv

# Run simulation
vsim -c tb_asic_analog_behavioral -do "run; quit"

# View waveforms
vsim tb_asic_analog_behavioral
# In GUI: File > Open VCD > asic_analog_tb.vcd
```

### Running with VCS/Synopsys

```bash
vcs -sverilog asic_analog_behavioral_v2.sv tb_asic_analog_behavioral.sv

./simv

# View waveforms
dve -vpd asic_analog_tb.vpd
```

### Running with Open-Source Tools

```bash
# Using Icarus Verilog + GTKWave
iverilog -g2009 asic_analog_behavioral_v2.sv tb_asic_analog_behavioral.sv
./a.out

gtkwave asic_analog_tb.vcd
```

---

## Behavioral Model Behavior

### Key Features

1. **8-Channel Multiplexer**: Real-valued input selection based on `channel_select`
2. **Input Buffering**: Simulates 10kΩ load with ~5% attenuation
3. **Op-Amp Stages**: Gain amplification (default 2x) with rail clamping
4. **Settling Delay**: Configurable output delay to account for analog transient response
5. **All-Real Signals**: Analog values represented as `real` type for accuracy

### Design Trade-offs

| Aspect | Simplified | Achieves |
|--------|-----------|----------|
| Frequency Response | Not modeled | Stable DC/low-freq behavior |
| Phase Delay | Simple fixed delay | Approximate settling time |
| Noise | Not included | Clean testbench runs |
| Temperature Effects | Not included | Nominal operation assumed |

---

## Calibration & Refinement

### Option 1: LTspice Measurement-Based Calibration

If you want to refine the behavioral model with measured LTspice data:

1. **Export LTspice waveform data:**
   - Run transient simulation in LTspice
   - Right-click on waveform > Export data as ASCII
   - Save as `asic_analog_data.csv` (time, V(n002), V(n022))

2. **Generate look-up table model:**
   ```bash
   python ltspice_converter.py asic_analog_data.csv \
       --name asic_analog_behavioral_lut \
       --resolution 12 \
       --ref 5.0
   ```

3. **Replace behavioral module with LUT version** in your RTL

### Option 2: Circuit Parameter Tuning

Modify these parameters in the module instantiation to match your measurements:

- `GAIN_U1` / `GAIN_U2`: Adjust if actual gain differs from ~2x
- `CONVERSION_DELAY_NS`: Update based on settling time observations
- Input attenuation factor (currently 0.95): Tune load impedance matching

---

## Troubleshooting

### Outputs Always Zero
- Check `rst_n` signal is released (high)
- Verify `clk` is toggling
- Confirm `analog_in` signals are in valid range (0-5V)

### Outputs Rail-to-Rail
- Reduce `GAIN_U1` / `GAIN_U2` parameters
- Check input signals don't exceed expected range
- Verify `VDD` parameter matches your system

### Settling Time Too Long/Short
- Adjust `CONVERSION_DELAY_NS` parameter
- Default 100ns; increase for slower analog response

### Unexpected Gain
- Calculate actual feedback ratio from R4/R8 resistor values
- Adjust `GAIN_U1` / `GAIN_U2` parameters to match

---

## Files Summary

| File | Purpose |
|------|---------|
| `asic_analog_behavioral_v2.sv` | Main RTL module (drop into your RTL) |
| `tb_asic_analog_behavioral.sv` | Standalone testbench for verification |
| `asic_analog_node_mapping.md` | Circuit I/O documentation |
| `ltspice_converter.py` | Generate measurement-based LUT models (optional) |
| `asic_analog.net` | Original LTspice netlist (reference) |

---

## Next Steps

1. ✓ Copy `asic_analog_behavioral_v2.sv` into your RTL project directory
2. ✓ Integrate module instantiation into your top-level design
3. ✓ Connect real-valued analog signal sources to `analog_in` ports
4. ✓ Route `channel_select` control from your RTL state machine
5. ✓ Connect `out_u2` / `out_u1` to ADC inputs or other analog processing blocks
6. ✓ (Optional) Run `tb_asic_analog_behavioral.sv` to verify functionality
7. ✓ (Optional) Refine gain/delay parameters based on circuit measurements

---

## Support

For issues with integration:
- Review the `complete_integration_example.sv` for a full working example
- Check testbench waveforms in GTKWave for signal behavior
- Compare behavioral vs. LTspice simulation waveforms to validate accuracy
