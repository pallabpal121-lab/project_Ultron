`timescale 1ns/1ps

// =======================================================
// 256-SENSOR ELECTRONIC SKIN-CELL TILE
// =======================================================
// This module scales the retained 16-sensor scan datapath into one
// 256-sensor electronic skin-cell tile. It is intentionally hierarchical:
// sixteen 16-sensor subcells are replicated, preserving the checked
// one-hot addressing behavior inside each local subcell.
module asic_256_sensor_tile (
    input  wire        rst,
    input  wire        mode,
    input  wire        freeze,
    input  wire [15:0] block_enable,
    input  wire [63:0] f_clk_256,
    output wire [255:0] sensor_sel_256
);

    genvar idx;
    generate
        for (idx = 0; idx < 16; idx = idx + 1) begin : SKIN_CELL
            wire [3:0] local_f_clk;
            wire [15:0] local_sensor_sel;

            assign local_f_clk = freeze ? 4'b0000 : f_clk_256[idx*4 +: 4];

            reconfigurable_sensor_system_16 u_subcell (
                .f_clk      (local_f_clk),
                .rst        (rst),
                .mode       (mode),
                .sensor_sel (local_sensor_sel)
            );

            assign sensor_sel_256[idx*16 +: 16] =
                block_enable[idx] ? local_sensor_sel : 16'h0000;
        end
    endgenerate

endmodule
