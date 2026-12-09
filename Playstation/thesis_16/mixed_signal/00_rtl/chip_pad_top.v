`timescale 1ns/1ps

// ==============================================================================
// SCL 180nm CIO250 I/O Pad-Frame Structural Wrapper (chip_pad_top)
// ==============================================================================
// Uses real SCL 180nm tsl18cio250 cells ($SCL180_PDK/iopad/cio250/4M1L):
//   - pc3d01 : 3.3 V CMOS input pad -> 1.8 V core level (digital control inputs)
//   - pc3o01 : 1.8 V core -> 3.3 V CMOS output buffer (PWM & sensor_sel_obs)
//   - pc3d00 : Unbuffered direct analog/ESD pass-through pad (p_in[7:0], t_in[7:0])
//
// PHYSICAL PAD-RING NOTE (for ICC2 IO placement & tapeout):
//   In addition to these signal pads, the physical pad frame requires power/
//   ground pads from tsl18cio250_4lm (instantiated via IO constraint/TDF file
//   or physical netlist):
//     * Digital core/IO rails : pvdc (VDD 1.8V), pv0c (VSS), pvda (VDDO 3.3V), pv0a (VSSO)
//     * Analog rails          : apvdi (AVDD), apv0i (AVSS), apvda (AVDDO 3.3V), apv0a (AVSSO)
//     * Rail isolation cuts   : apfeedendringl, apfeedendringr + IO corner/filler pads
//   NOTE: chip_pad_top is linked against tsl18cio250_max.db and tsl18fs120_scl_ss.db
//   for structural integrity; analog_afe remains a Verilog blackbox until custom
//   analog layout/PEX and timing/power/abstract views (.db/.lef/.gds/.cdl) exist.
// ==============================================================================
module chip_pad_top #(
    parameter integer PRESCALE_DIV = 1000
) (
    // Digital Package Pins (3.3 V I/O ring via pc3d01 / pc3o01)
    input  wire        pad_clk,
    input  wire        pad_rst,
    input  wire        pad_cfg_wr,
    input  wire [1:0]  pad_lane_sel,
    input  wire [1:0]  pad_f_sel,
    input  wire        pad_mode_wr,
    input  wire        pad_mode_in,
    input  wire        pad_freeze,
    output wire [3:0]  pad_pwm_out,
    output wire [15:0] pad_sensor_sel_obs,

    // Analog Sensor Package Pins (direct unbuffered pass-through via pc3d00)
    inout  wire [7:0]  pad_p_in,
    inout  wire [7:0]  pad_t_in
);
    wire        clk_core, rst_core, cfg_wr_core, mode_wr_core, mode_in_core, freeze_core;
    wire [1:0]  lane_sel_core, f_sel_core;
    wire [3:0]  pwm_out_core;
    wire [7:0]  p_in_afe, t_in_afe;
    wire [15:0] sensor_sel_core;

    pc3d01 u_pad_clk     (.PAD(pad_clk),     .CIN(clk_core));
    pc3d01 u_pad_rst     (.PAD(pad_rst),     .CIN(rst_core));
    pc3d01 u_pad_cfg_wr  (.PAD(pad_cfg_wr),  .CIN(cfg_wr_core));
    pc3d01 u_pad_mode_wr (.PAD(pad_mode_wr), .CIN(mode_wr_core));
    pc3d01 u_pad_mode_in (.PAD(pad_mode_in), .CIN(mode_in_core));
    pc3d01 u_pad_freeze  (.PAD(pad_freeze),  .CIN(freeze_core));

    genvar k;
    generate
        for (k = 0; k < 2; k = k + 1) begin : GEN_CFG_PADS
            pc3d01 u_pad_lane (.PAD(pad_lane_sel[k]), .CIN(lane_sel_core[k]));
            pc3d01 u_pad_fsel (.PAD(pad_f_sel[k]),    .CIN(f_sel_core[k]));
        end
        for (k = 0; k < 4; k = k + 1) begin : GEN_PWM_PADS
            pc3o01 u_pad_pwm  (.I(pwm_out_core[k]),   .PAD(pad_pwm_out[k]));
        end
        for (k = 0; k < 8; k = k + 1) begin : GEN_ANA_PADS
            pc3d00 u_pad_pin  (.PAD(pad_p_in[k]),     .PADR(p_in_afe[k]));
            pc3d00 u_pad_tin  (.PAD(pad_t_in[k]),     .PADR(t_in_afe[k]));
        end
        for (k = 0; k < 16; k = k + 1) begin : GEN_OBS_PADS
            pc3o01 u_pad_obs  (.I(sensor_sel_core[k]), .PAD(pad_sensor_sel_obs[k]));
        end
    endgenerate

    chip_top #(
        .PRESCALE_DIV (PRESCALE_DIV)
    ) u_chip_top (
        .clk            (clk_core),
        .rst            (rst_core),
        .cfg_wr         (cfg_wr_core),
        .lane_sel       (lane_sel_core),
        .f_sel          (f_sel_core),
        .mode_wr        (mode_wr_core),
        .mode_in        (mode_in_core),
        .freeze         (freeze_core),
        .pwm_out        (pwm_out_core),
        .p_in           (p_in_afe),
        .t_in           (t_in_afe),
        .sensor_sel_obs (sensor_sel_core)
    );

endmodule
