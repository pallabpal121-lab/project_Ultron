# ASIC Analog Block Node Mapping

This document captures the exact input/output node mapping for `asic_analog.asc` based on the generated LTspice netlist (`asic_analog.net`).

## Identified I/O nodes

- `analog_input[0]` -> node `N005` (LTspice source `V1`, file `p1.txt`)
- `analog_input[1]` -> node `N010` (LTspice source `V2`, file `p2.txt`)
- `analog_input[2]` -> node `N012` (LTspice source `V3`, file `p3.txt`)
- `analog_input[3]` -> node `N014` (LTspice source `V4`, file `p4.txt`)
- `analog_input[4]` -> node `N019` (LTspice source `V5`, file `p5.txt`)
- `analog_input[5]` -> node `N025` (LTspice source `V6`, file `p6.txt`)
- `analog_input[6]` -> node `N027` (LTspice source `V7`, file `p7.txt`)
- `analog_input[7]` -> node `N029` (LTspice source `V8`, file `p8.txt`)

## Power rails

- `VDD` -> node `N003` / `N021` (sources `V18` and `V20`, both 5 V)
- `GND` -> node `0`

## Primary behavioral outputs

- `analog_out_u2` -> node `N002` (output of op amp `U2`)
- `analog_out_u1` -> node `N022` (output of op amp `U1`)

## Important internal signals

- `N006` / `N020` represent the shared analog bank node after the MOSFET switching network.
- `N007` and `N023` are the buffered inputs to the two op amps.
- `V9..V16` are internal pulse sources used to gate the input MOSFET switches and are not external interface pins.

## Notes

- The original LTspice schematic is a time-multiplexed analog front-end with 8 PWL sensor inputs.
- The behavioral RTL model should therefore expose the eight sensor analog inputs and the two top-level op amp outputs.
- The exact behavior of the analog network is best captured by sampling the node voltages at `N002` and `N022` from LTspice export data.

## Suggested RTL interface

- `input real analog_input[7:0]`
- `output real analog_out_u2`
- `output real analog_out_u1`
- `input logic clk`
- `input logic rst_n`
- `output logic ready`

Use the generated behavioral wrapper in `asic_analog_behavioral.sv` as the integration contract.
