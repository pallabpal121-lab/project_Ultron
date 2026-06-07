# Vivado Mixed-Signal Simulation Setup

This folder contains the updated behavioral integration for your ASIC project.

## File List

Add these files to Vivado as SystemVerilog simulation sources:

1. `asic_16_sensor_dut.sv`
2. `asic_analog_behavioral_v2.sv`
3. `flash_adc_behavioral.sv`
4. `asic_mixed_signal_top.sv`
5. `tb_asic_mixed_signal_top.sv`

Set `tb_asic_mixed_signal_top` as the simulation top.

## Sensor Mapping

The 16 analog input channels are mapped like this:

| Channel | Sensor file | Meaning |
|---:|---|---|
| `analog_in[0]` | `p1.txt` | Pressure 1 |
| `analog_in[1]` | `p2.txt` | Pressure 2 |
| `analog_in[2]` | `p3.txt` | Pressure 3 |
| `analog_in[3]` | `p4.txt` | Pressure 4 |
| `analog_in[4]` | `p5.txt` | Pressure 5 |
| `analog_in[5]` | `p6.txt` | Pressure 6 |
| `analog_in[6]` | `p7.txt` | Pressure 7 |
| `analog_in[7]` | `p8.txt` | Pressure 8 |
| `analog_in[8]` | `t1.txt` | Temperature 1 |
| `analog_in[9]` | `t2.txt` | Temperature 2 |
| `analog_in[10]` | `t3.txt` | Temperature 3 |
| `analog_in[11]` | `t4.txt` | Temperature 4 |
| `analog_in[12]` | `t5.txt` | Temperature 5 |
| `analog_in[13]` | `t6.txt` | Temperature 6 |
| `analog_in[14]` | `t7.txt` | Temperature 7 |
| `analog_in[15]` | `t8.txt` | Temperature 8 |

The testbench reads these files from:

`C:/Users/palla/OneDrive/Desktop/Thesis/sensor data`

Each sensor file is expected to have two columns:

```text
time value
```

Only the second column is used as the sensor voltage.

## Functional Flow

```text
ASIC sensor_sel[15:0] + mode
        |
        v
two asic_analog_behavioral_v2 instances
        |
        +--> pressure_out_u2     = pressure p1..p4 / 8-channel combined path
        +--> pressure_out_u1     = pressure p5..p8 / 8-channel combined path
        +--> temperature_out_u2  = temperature t1..t4 / 8-channel combined path
        +--> temperature_out_u1  = temperature t5..t8 / 8-channel combined path
        |
        v
four flash_adc_behavioral instances
        |
        v
analog_data[31:0]
        |
        v
ASIC digital_data input
        |
        v
pwm_out[3:0]
```

## Mode Behavior

Mode 0 is `4x4`:

- The digital ASIC produces one selected bit inside each 4-sensor group.
- The analog model groups the pressure and temperature banks in chunks of 4.

Mode 1 is `8x2`:

- The digital ASIC produces one selected bit inside each 8-sensor group.
- The analog model treats pressure as one 8-channel bank and temperature as one 8-channel bank.

## ADC Packing

Four 12-bit flash ADC outputs are available in full precision:

```systemverilog
adc_data_full = {
    pressure_adc_u2_code,
    pressure_adc_u1_code,
    temperature_adc_u2_code,
    temperature_adc_u1_code
};
```

The existing ASIC `digital_data` input is only 32 bits, so the wrapper also
creates an 8-bit-per-output packed value:

```systemverilog
analog_data = {
    temperature_adc_u1_code[11:4],
    temperature_adc_u2_code[11:4],
    pressure_adc_u1_code[11:4],
    pressure_adc_u2_code[11:4]
};
```

So:

- `adc_data_full[47:36]` = pressure U2/N002 full 12-bit ADC
- `adc_data_full[35:24]` = pressure U1/N022 full 12-bit ADC
- `adc_data_full[23:12]` = temperature U2/N002 full 12-bit ADC
- `adc_data_full[11:0]` = temperature U1/N022 full 12-bit ADC
- `analog_data[7:0]` = pressure U2 upper 8 bits
- `analog_data[15:8]` = pressure U1 upper 8 bits
- `analog_data[23:16]` = temperature U2 upper 8 bits
- `analog_data[31:24]` = temperature U1 upper 8 bits

## Important Note

The analog and flash ADC files are behavioral simulation models. They use `real`
values and are for Vivado simulation, not FPGA synthesis.
