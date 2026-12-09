`timescale 1ns/1ps

// ==============================================================================
// Analog Front-End (AFE) + 12-Bit ADC Interface Shell (Architectural Blackbox)
// ==============================================================================
// NOTE: This module is a structural interface placeholder only. Before physical
// chip_top synthesis/PnR/LVS, replace with the foundry-characterized analog_afe
// macro views (.lib/.db timing+power, .lef abstract, .gds, .cdl, Verilog/AMS).
// Power domain: VDDA = 3.3 V, VSSA = 0.0 V.
// ==============================================================================
(* blackbox *)
module analog_afe (
    input  wire        sample_clk,
    input  wire        mode_ctrl,     // 3.3 V domain: 0 = 4x4 (U1+U2 active), 1 = 2x8 (U1 shunted)
    input  wire [15:0] sensor_sel,    // 3.3 V domain: one-hot MUX gate selects
    input  wire [7:0]  p_in,          // Analog pressure inputs p1..p8 (electrical in physical macro)
    input  wire [7:0]  t_in,          // Analog temperature inputs t1..t8 (electrical in physical macro)
    output wire        data_valid,    // Quantized sample strobe to digital core
    output wire [31:0] digital_data   // Packed 4x8-bit ADC MSBs: {T_U1, T_U2, P_U1, P_U2}
);
endmodule
