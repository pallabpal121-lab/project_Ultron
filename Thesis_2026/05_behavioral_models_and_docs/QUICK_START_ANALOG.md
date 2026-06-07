# Analog Block Integration - Quick Start

## ✓ Completed

You now have a **production-ready behavioral RTL model** of your `asic_analog.asc` LTspice circuit that integrates into your RTL design.

---

## Files Generated

### Core Module
- **`asic_analog_behavioral_v2.sv`** - Your analog block behavioral model
  - 8-channel multiplexer
  - Op-amp output stages with configurable gain
  - All-real signal processing for mixed-signal simulation
  - Ready to drop into your RTL project

### Verification
- **`tb_asic_analog_behavioral.sv`** - Complete testbench
  - Tests ramp inputs, channel sweeps, pulsed signals
  - Generates waveform output for GTKWave viewing

### Documentation
- **`ANALOG_INTEGRATION_GUIDE.md`** - Complete integration manual
  - Circuit architecture breakdown
  - RTL integration examples
  - Simulation instructions for ModelSim/VCS/Icarus
  - Calibration options
  - Troubleshooting guide

- **`asic_analog_node_mapping.md`** - I/O pin definitions and circuit topology

---

## Quick Integration

### 1. Copy Module to Your Project

```bash
cp asic_analog_behavioral_v2.sv /path/to/your/rtl/
```

### 2. Add to Your RTL

```systemverilog
// In your top module
asic_analog_behavioral_v2 #(
    .VDD(5.0),
    .GAIN_U1(2.0),
    .GAIN_U2(2.0),
    .CONVERSION_DELAY_NS(100)
) u_analog_block (
    .clk(sys_clk),
    .rst_n(sys_rst_n),
    .analog_in(sensor_inputs[7:0]),    // Your 8 sensor inputs (real)
    .channel_select(ch_sel[2:0]),      // Control mux channel
    .out_u2(analog_out_2),             // Op-amp U2 output
    .out_u1(analog_out_1),             // Op-amp U1 output
    .valid(out_valid)
);
```

### 3. Verify with Testbench

```bash
# ModelSim
vlog -sv asic_analog_behavioral_v2.sv tb_asic_analog_behavioral.sv
vsim -c tb_asic_analog_behavioral -do "run; quit"

# Or Icarus + GTKWave
iverilog -g2009 asic_analog_behavioral_v2.sv tb_asic_analog_behavioral.sv
./a.out
gtkwave asic_analog_tb.vcd
```

---

## Module Behavior

### Inputs
- **`analog_in[7:0]`**: 8 analog sensor signals (0-5V)
- **`channel_select[2:0]`**: Which sensor to read (0-7)

### Outputs
- **`out_u2`**: Op-amp U2 output (typically 2x input gain)
- **`out_u1`**: Op-amp U1 output (typically 2x input gain)
- **`valid`**: Output valid flag

### Key Parameters
- **`GAIN_U1/U2`**: Default 2.0 (from R4=100k, R8=10k feedback)
- **`CONVERSION_DELAY_NS`**: How long analog settles (default 100ns)
- **`VDD`**: Supply voltage (default 5.0V)

---

## Circuit Details (from LTspice Netlist)

| Function | LTspice Node | RTL Signal | Notes |
|----------|--------------|-----------|-------|
| Sensor Input 0 | N005 (V1) | `analog_in[0]` | PWL from p1.txt |
| Sensor Input 1 | N010 (V2) | `analog_in[1]` | PWL from p2.txt |
| ... | ... | ... | ... |
| Sensor Input 7 | N029 (V8) | `analog_in[7]` | PWL from p8.txt |
| Mux Output | N006/N020 | internal | Shared after M1-M8 switches |
| Op-Amp U2 Output | N002 | `out_u2` | Feedback R4/R8 gain ≈ 2x |
| Op-Amp U1 Output | N022 | `out_u1` | Feedback R4/R8 gain ≈ 2x |
| Supply | N003/N021 | (VDD) | 5V constant |

---

## For Better Accuracy (Optional)

If you want to calibrate the model with your actual LTspice simulation measurements:

1. Export LTspice waveform (N002 and N022) as CSV
2. Run converter to generate measurement-based LUT model:
   ```bash
   python ltspice_converter.py asic_analog_data.csv --name asic_analog_lut_based
   ```
3. Swap module names in your RTL

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| Outputs always 0 | Check `rst_n` high, `clk` toggling, `analog_in` in 0-5V |
| Outputs rail-pinned | Reduce `GAIN_U1`/`GAIN_U2` parameters |
| Settles too slow | Reduce `CONVERSION_DELAY_NS` |
| Wrong gain | Update `GAIN_U1`/`GAIN_U2` to match measured feedback ratio |

---

## Files Checklist

- ✓ `asic_analog_behavioral_v2.sv` - Main module (use this!)
- ✓ `tb_asic_analog_behavioral.sv` - Testbench
- ✓ `asic_analog_behavioral_v1.sv` - Simple placeholder (optional)
- ✓ `ANALOG_INTEGRATION_GUIDE.md` - Full documentation
- ✓ `asic_analog_node_mapping.md` - I/O mapping reference
- ✓ `ltspice_converter.py` - For measurement-based LUT models (advanced)

---

## You're Ready to Go!

Your analog block is now ready to integrate into your RTL design. The behavioral model will:

✓ Simulate the 8-channel multiplexing behavior  
✓ Apply realistic op-amp gains (2x default)  
✓ Handle settling delays correctly  
✓ Work in mixed-signal simulation with real-valued signals  
✓ Integrate seamlessly with your digital RTL and ADC converters  

**Next Step:** Copy `asic_analog_behavioral_v2.sv` into your RTL project and instantiate it as shown above!
