# 256-Sensor Electronic Skin-Cell RTL Verification

This folder now retains the 256-sensor RTL wrapper and its self-checking XSim verification.

## RTL artifacts

- `asic_256_sensor_tile.v`
  - Replicates sixteen `reconfigurable_sensor_system_16` subcells.
  - Produces one 256-bit `sensor_sel_256` output.
  - Supports shared `mode`, `freeze`, and per-subcell `block_enable`.

- `simulation_sources/tb_asic_256_sensor_tile.sv`
  - Self-checking Xilinx XSim testbench.
  - Verifies reset behavior, Mode 0 one-hot structure, Mode 1 one-hot structure, full scan-state coverage, disabled-subcell masking, and freeze-held output stability.

## Latest retained run

Logs are stored at:

`..\99_Archive_Intermediate\Codex_Checks\_codex_256_rtl_verify\`

The latest `03_xsim_256.log` reports:

`RESULT: PASS (197/197 checks passed)`

## Scope note

This is RTL simulation evidence for the 256-sensor electronic skin-cell wrapper. It is not a post-route FPGA result, ASIC physical implementation result, or silicon measurement result.
