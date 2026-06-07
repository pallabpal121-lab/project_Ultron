// ========================================================================
// ASIC SystemVerilog Interface
// ========================================================================
`ifndef ASIC_IF_SV
`define ASIC_IF_SV

interface asic_if (input logic clk, input logic clk_pwm, input logic rst);

    // Configuration Interface
    logic        cfg_wr;
    logic [1:0]  lane_sel;
    logic [1:0]  f_sel;
    logic        mode_wr;
    logic        mode_in;

    // Data Update Interface
    logic        data_valid;
    logic [31:0] digital_data;
    logic        freeze;

    // Output Interface
    logic [15:0] sensor_sel;
    logic [3:0]  pwm_out;

    // Clocking block for Config Driver
    clocking config_cb @(posedge clk);
        default input #1ns output #1ns;
        output cfg_wr;
        output lane_sel;
        output f_sel;
        output mode_wr;
        output mode_in;
    endclocking

    // Clocking block for Data Driver
    clocking data_cb @(posedge clk);
        default input #1ns output #1ns;
        output data_valid;
        output digital_data;
        output freeze;
    endclocking

    // Clocking block for Monitor
    clocking monitor_cb @(posedge clk);
        default input #1ns output #1ns;
        input  cfg_wr;
        input  lane_sel;
        input  f_sel;
        input  mode_wr;
        input  mode_in;
        input  data_valid;
        input  digital_data;
        input  freeze;
        input  sensor_sel;
        input  pwm_out;
    endclocking

    // Modports
    modport config_drv (clocking config_cb, input rst);
    modport data_drv   (clocking data_cb,   input rst);
    modport monitor    (clocking monitor_cb, input rst);

endinterface

`endif // ASIC_IF_SV
