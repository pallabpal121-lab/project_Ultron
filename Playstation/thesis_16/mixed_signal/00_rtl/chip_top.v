`timescale 1ns/1ps

// ==============================================================================
// Structural Mixed-Signal Chip-Top Wrapper (Thesis 16, SCL 180nm)
// ==============================================================================
// SCOPE & SYNTHESIZABILITY NOTES:
//   - Synthesizable structural wrapper connecting the signed-off 69-pin
//     1.8 V digital core (asic) with the 3.3 V analog_afe macro boundary.
//   - Avoids hierarchical internal net taps (mode_ctrl_lv is shadowed locally
//     from clk/rst/mode_wr/mode_in using exact u_ctrl reset-sync semantics) so
//     the signed-off 69-pin digital/00_rtl/asic.v macro and digital/12_outputs/
//     deliverables remain unmodified. Before physical chip-top tapeout, expose
//     mode_out explicitly as a 70th port on asic and re-run digital/01..10.
//   - analog_afe remains a Verilog blackbox until custom transistor ADC + AFE
//     layout/PEX and Liberty/LEF/CDL/GDS views are generated; real transistor
//     1.8 V <-> 3.3 V boundary level shifters are verified in HSPICE under
//     analog/05b_level_shifter_1v8_3v3/.
// ==============================================================================
module chip_top #(
    parameter integer PRESCALE_DIV = 1000
) (
    // 1.8 V Digital Core Interface (bridged off-chip by tsl18cio250 I/O pads)
    input  wire        clk,
    input  wire        rst,
    input  wire        cfg_wr,
    input  wire [1:0]  lane_sel,
    input  wire [1:0]  f_sel,
    input  wire        mode_wr,
    input  wire        mode_in,
    input  wire        freeze,
    output wire [3:0]  pwm_out,

    // 3.3 V Analog Sensor Pins (bridged off-chip by pc3d00 direct ESD pads)
    input  wire [7:0]  p_in,
    input  wire [7:0]  t_in,

    // External Test / Observation Hooks (optional DFT/monitor pass-through)
    output wire [15:0] sensor_sel_obs
);
    // 1.8 V Digital Core <-> Voltage-Crossing Boundary Signals
    wire [15:0] sensor_sel_lv;
    (* ASYNC_REG = "true" *) reg rst_shadow1, rst_shadow2;
    reg         mode_ctrl_lv;
    wire        afe_data_valid_hv;
    wire [31:0] afe_digital_data_hv;

    // Boundary level-shifted interconnect (physically inside analog_afe boundary
    // in custom SCL 180nm n18/p18 + nhv/phv cells, or via UPF cell insertion)
    wire [15:0] sensor_sel_hv       = sensor_sel_lv;
    wire        mode_ctrl_hv        = mode_ctrl_lv;
    wire        afe_data_valid_lv   = afe_data_valid_hv;
    wire [31:0] afe_digital_data_lv = afe_digital_data_hv;

    // Cycle-exact synthesizable shadow of asic/u_ctrl.mode_out (avoids VER-264
    // cross-hierarchy reference while preserving the signed-off 69-pin asic macro)
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            rst_shadow1 <= 1'b1;
            rst_shadow2 <= 1'b1;
        end else begin
            rst_shadow1 <= 1'b0;
            rst_shadow2 <= rst_shadow1;
        end
    end

    always @(posedge clk or posedge rst_shadow2) begin
        if (rst_shadow2)
            mode_ctrl_lv <= 1'b0;
        else if (mode_wr)
            mode_ctrl_lv <= mode_in;
    end

    asic #(
        .PRESCALE_DIV (PRESCALE_DIV)
    ) u_digital_core (
        .clk          (clk),
        .rst          (rst),
        .cfg_wr       (cfg_wr),
        .lane_sel     (lane_sel),
        .f_sel        (f_sel),
        .mode_wr      (mode_wr),
        .mode_in      (mode_in),
        .data_valid   (afe_data_valid_lv),
        .digital_data (afe_digital_data_lv),
        .freeze       (freeze),
        .sensor_sel   (sensor_sel_lv),
        .pwm_out      (pwm_out)
    );

    assign sensor_sel_obs = sensor_sel_lv;

    analog_afe u_analog_afe (
        .sample_clk   (clk),
        .mode_ctrl    (mode_ctrl_hv),
        .sensor_sel   (sensor_sel_hv),
        .p_in         (p_in),
        .t_in         (t_in),
        .data_valid   (afe_data_valid_hv),
        .digital_data (afe_digital_data_hv)
    );

endmodule
