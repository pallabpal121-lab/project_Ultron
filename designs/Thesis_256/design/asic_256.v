`timescale 1ns/1ps
/* verilator lint_off DECLFILENAME */

// `clk` is the main 20 kHz master clock (50 us period), used as the timing reference for the PWM block.
// `f_out` provides per-lane divided clocks for the separate sensor scan domains.
// The PWM block operates directly in the `clk` (master clock) domain, independent of `f_out` timing.
// PWM duty values are latched from the sensor domain updates only at the start of a PWM period (period boundary).

// =======================================================
// TOP-LEVEL ASIC MODULE (PARAMETERIZED & SCALABLE)
// =======================================================
module asic_256 #(
    parameter NUM_SENSORS   = 256,
    parameter NUM_ACTUATORS = 1 << ($clog2(NUM_SENSORS) / 2),
    parameter DATA_WIDTH    = 8,
    parameter NUM_LANES     = 1 << ($clog2(NUM_SENSORS) / 2)
) (
    input  wire                                   clk,
    input  wire                                   clk_pwm,
    input  wire                                   rst,
    input  wire                                   cfg_wr,
    input  wire [$clog2(NUM_LANES)-1:0]           lane_sel,     // Select one of the clock lanes
    input  wire [$clog2(NUM_LANES)-1:0]           f_sel,        // Divider selection (parameterized tap select)
    input  wire                                   mode_wr,
    input  wire [1:0]                             mode_in,      // 2-bit mode selection
    input  wire                                   data_valid,
    input  wire [NUM_ACTUATORS*DATA_WIDTH-1:0]   digital_data, // Parallel data input
    input  wire                                   freeze,
    output wire [NUM_SENSORS-1:0]                 sensor_sel,   // Sensor selection hot-bit
    output wire [NUM_ACTUATORS-1:0]               pwm_out       // Actuator PWM outputs
);
    wire [NUM_LANES-1:0] f_out_w;
    wire [1:0]           mode_out_w;
    wire [NUM_SENSORS-1:0] sensor_sel_w;

    controller #(.NUM_LANES(NUM_LANES)) u_ctrl (
        .clk      (clk),
        .rst      (rst),
        .cfg_wr   (cfg_wr),
        .lane_sel (lane_sel),
        .f_sel    (f_sel),
        .mode_wr  (mode_wr),
        .mode_in  (mode_in),
        .mode_out (mode_out_w),
        .freeze   (freeze),
        .f_out    (f_out_w)
    );

    reconfigurable_sensor_system_256 #(
        .NUM_SENSORS(NUM_SENSORS),
        .NUM_LANES(NUM_LANES)
    ) u_sensor (
        .f_clk      (f_out_w),
        .rst        (rst),
        .mode       (mode_out_w),
        .sensor_sel (sensor_sel_w)
    );

    reconfigurable_signal_fixed_actuators_256 #(
        .NUM_ACTUATORS(NUM_ACTUATORS),
        .DATA_WIDTH(DATA_WIDTH),
        .NUM_LANES(NUM_LANES)
    ) u_actuators (
        .clk          (clk),
        .clk_pwm      (clk_pwm),
        .rst          (rst),
        .mode         (mode_out_w),
        .f_clk        (f_out_w),
        .sensor_sel   (sensor_sel_w),
        .data_valid   (data_valid),
        .digital_data (digital_data),
        .freeze       (freeze),
        .pwm_out      (pwm_out)
    );

    assign sensor_sel = sensor_sel_w;

endmodule


// =======================================================
// CONTROLLER FOR DYNAMIC CLOCK LANES
// =======================================================
module controller #(
    parameter NUM_LANES = 16
) (
    input  wire                         clk,
    input  wire                         rst,
    input  wire                         cfg_wr,
    input  wire [$clog2(NUM_LANES)-1:0] lane_sel,
    input  wire [$clog2(NUM_LANES)-1:0] f_sel,
    input  wire                         mode_wr,
    input  wire [1:0]                   mode_in,
    output reg  [1:0]                   mode_out,
    input  wire                         freeze,
    output wire [NUM_LANES-1:0]         f_out
);
    wire [NUM_LANES-1:0] clk_taps;

    f_div #(.WIDTH(NUM_LANES)) u_div (
        .clk  (clk),
        .rst  (rst),
        .taps (clk_taps)
    );

    reg [$clog2(NUM_LANES)-1:0] sel_reg [0:NUM_LANES-1];

    // Parameterized write decoder to avoid complex 2D memories and synth check warnings
    genvar i_sel;
    generate
        for (i_sel = 0; i_sel < NUM_LANES; i_sel = i_sel + 1) begin : SEL_REG_UPDATE
            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    sel_reg[i_sel] <= {$clog2(NUM_LANES){1'b0}};
                end else if (cfg_wr && (lane_sel == i_sel)) begin
                    sel_reg[i_sel] <= f_sel;
                end
            end
        end
    endgenerate

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            mode_out <= 2'b00;
        end else if (mode_wr) begin
            mode_out <= mode_in;
        end
    end

    // Clock gating with freeze signal and mode-dependent active lanes.
    // f_out is the sensor scan clock selected by f_sel.
    // PWM logic runs from master clk independently; there is no true clock
    // multiplication here.
    genvar g;
    generate
        for (g = 0; g < NUM_LANES; g = g + 1) begin : CLK_GATE
            wire lane_active = (mode_out == 2'b00) ? 1'b1 :                  // Mode 0: All 16 lanes active
                               (mode_out == 2'b01) ? (g < 8) :               // Mode 1: Only 8 lanes active
                               (mode_out == 2'b10) ? (g < 4) :               // Mode 2: Only 4 lanes active
                                                     (g < 2);                // Mode 3: Only 2 lanes active
            wire clk_en = !(freeze || !lane_active);
            wire gated_f_clk;

`ifdef SYNTHESIS
            sky130_fd_sc_hd__dlclkp_1 clk_gate_inst (
                .CLK(clk_taps[sel_reg[g]]),
                .GATE(clk_en),
                .GCLK(gated_f_clk)
            );
`else
    `ifdef __YOSYS__
            sky130_fd_sc_hd__dlclkp_1 clk_gate_inst (
                .CLK(clk_taps[sel_reg[g]]),
                .GATE(clk_en),
                .GCLK(gated_f_clk)
            );
    `else
            reg latch_en;
            always @(clk_taps[sel_reg[g]] or clk_en) begin
                if (!clk_taps[sel_reg[g]])
                    latch_en <= clk_en;
            end
            assign gated_f_clk = clk_taps[sel_reg[g]] & latch_en;
    `endif
`endif

            assign f_out[g] = gated_f_clk;
        end
    endgenerate

endmodule


// =======================================================
// PARAMETERIZED CLOCK DIVIDER
// =======================================================
module f_div #(
    parameter WIDTH = 16
) (
    input  wire             clk,
    input  wire             rst,
    output reg  [WIDTH-1:0] taps
);
    always @(posedge clk or posedge rst) begin
        if (rst) 
            taps <= {WIDTH{1'b0}};
        else     
            taps <= taps + {{WIDTH-1{1'b0}}, 1'b1};
    end
endmodule


// =======================================================
// RECONFIGURABLE SENSOR SYSTEM (PARAMETERIZED)
// =======================================================
module reconfigurable_sensor_system_256 #(
    parameter NUM_SENSORS = 256,
    parameter NUM_LANES   = 16
) (
    input  wire [NUM_LANES-1:0]     f_clk,
    input  wire                     rst,
    input  wire [1:0]               mode,
    output wire [NUM_SENSORS-1:0]   sensor_sel
);
    localparam S0 = NUM_SENSORS / NUM_LANES;
    localparam W0 = $clog2(S0);

    localparam L1 = NUM_LANES / 2;
    localparam S1 = S0 * 2;
    localparam W1 = $clog2(S1);

    localparam L2 = NUM_LANES / 4;
    localparam S2 = S0 * 4;
    localparam W2 = $clog2(S2);

    localparam L3 = NUM_LANES / 8;
    localparam S3 = S0 * 8;
    localparam W3 = $clog2(S3);

    // Mode 0: L0 active lanes, each scanning S0 sensors
    wire en_m0 = (mode == 2'b00);
    wire [NUM_SENSORS-1:0] sel_m0;
    genvar g0;
    generate
        for (g0 = 0; g0 < NUM_LANES; g0 = g0 + 1) begin : G0
            wire [S0-1:0] sel_local;
            addr_counter #(.WIDTH(W0), .MAX_COUNT(S0-1)) U0 (
                .clk        (f_clk[g0]),
                .rst        (rst),
                .en         (en_m0),
                .sensor_sel (sel_local)
            );
            assign sel_m0[g0*S0 +: S0] = sel_local;
        end
    endgenerate

    // Mode 1: L1 active lanes, each scanning S1 sensors
    wire en_m1 = (mode == 2'b01);
    wire [NUM_SENSORS-1:0] sel_m1;
    genvar g1;
    generate
        for (g1 = 0; g1 < L1; g1 = g1 + 1) begin : G1
            wire [S1-1:0] sel_local;
            addr_counter #(.WIDTH(W1), .MAX_COUNT(S1-1)) U1 (
                .clk        (f_clk[g1]),
                .rst        (rst),
                .en         (en_m1),
                .sensor_sel (sel_local)
            );
            genvar i1;
            for (i1 = 0; i1 < S0; i1 = i1 + 1) begin : MAP1
                assign sel_m1[S0 * g1 + i1]      = sel_local[2 * i1];
                assign sel_m1[S0 * (g1 + L1) + i1] = sel_local[2 * i1 + 1];
            end
        end
    endgenerate

    // Mode 2: L2 active lanes, each scanning S2 sensors
    wire en_m2 = (mode == 2'b10);
    wire [NUM_SENSORS-1:0] sel_m2;
    genvar g2;
    generate
        for (g2 = 0; g2 < L2; g2 = g2 + 1) begin : G2
            wire [S2-1:0] sel_local;
            addr_counter #(.WIDTH(W2), .MAX_COUNT(S2-1)) U2 (
                .clk        (f_clk[g2]),
                .rst        (rst),
                .en         (en_m2),
                .sensor_sel (sel_local)
            );
            genvar i2;
            for (i2 = 0; i2 < S0; i2 = i2 + 1) begin : MAP2
                assign sel_m2[S0 * g2 + i2]         = sel_local[4 * i2];
                assign sel_m2[S0 * (g2 + L2) + i2]    = sel_local[4 * i2 + 1];
                assign sel_m2[S0 * (g2 + 2*L2) + i2]  = sel_local[4 * i2 + 2];
                assign sel_m2[S0 * (g2 + 3*L2) + i2]  = sel_local[4 * i2 + 3];
            end
        end
    endgenerate

    // Mode 3: L3 active lanes, each scanning S3 sensors
    wire en_m3 = (mode == 2'b11);
    wire [NUM_SENSORS-1:0] sel_m3;
    genvar g3;
    generate
        for (g3 = 0; g3 < L3; g3 = g3 + 1) begin : G3
            wire [S3-1:0] sel_local;
            addr_counter #(.WIDTH(W3), .MAX_COUNT(S3-1)) U3 (
                .clk        (f_clk[g3]),
                .rst        (rst),
                .en         (en_m3),
                .sensor_sel (sel_local)
            );
            genvar i3, b3;
            for (i3 = 0; i3 < S0; i3 = i3 + 1) begin : MAP3_I
                for (b3 = 0; b3 < 8; b3 = b3 + 1) begin : MAP3_B
                    assign sel_m3[S0 * (g3 + L3 * b3) + i3] = sel_local[8 * i3 + b3];
                end
            end
        end
    endgenerate

    wire [NUM_SENSORS-1:0] sensor_sel_comb = (mode == 2'b00) ? sel_m0 :
                                             (mode == 2'b01) ? sel_m1 :
                                             (mode == 2'b10) ? sel_m2 : sel_m3;

    assign sensor_sel = sensor_sel_comb;

endmodule


// =======================================================
// PARAMETERIZED ADDRESS COUNTER & DECODER
// =======================================================
module addr_counter #(
    parameter WIDTH = 4,
    parameter MAX_COUNT = 15
) (
    input  wire              clk,
    input  wire              rst,
    input  wire              en,
    output reg [MAX_COUNT:0] sensor_sel
);
    reg [WIDTH-1:0] cnt;
    
    always @(posedge clk or posedge rst) begin
        if (rst)
            cnt <= {WIDTH{1'b0}};
        else if (en)
            cnt <= (cnt == MAX_COUNT[WIDTH-1:0]) ? {WIDTH{1'b0}} : (cnt + {{WIDTH-1{1'b0}}, 1'b1});
    end
    
    always @(posedge clk or posedge rst) begin
        if (rst)
            sensor_sel <= {(MAX_COUNT+1){1'b0}};
        else if (en)
            sensor_sel <= ({(MAX_COUNT+1){1'b0}} + 1'b1) << cnt;
        else
            sensor_sel <= {(MAX_COUNT+1){1'b0}};
    end
endmodule


// =======================================================
// RECONFIGURABLE ACTUATOR SYSTEM (PARAMETERIZED)
// =======================================================
module reconfigurable_signal_fixed_actuators_256 #(
    parameter NUM_ACTUATORS = 16,
    parameter DATA_WIDTH    = 8,
    parameter NUM_LANES     = 16,
    parameter NUM_SENSORS   = 256
) (
    input  wire                                    clk,
    input  wire                                    clk_pwm,
    input  wire                                    rst,
    input  wire [1:0]                              mode,
    /* verilator lint_off UNUSEDSIGNAL */
    input  wire [NUM_LANES-1:0]                    f_clk,
    input  wire [NUM_SENSORS-1:0]                  sensor_sel,
    /* verilator lint_on UNUSEDSIGNAL */
    input  wire                                    data_valid,
    input  wire [NUM_ACTUATORS*DATA_WIDTH-1:0]    digital_data,
    input  wire                                    freeze,
    output wire [NUM_ACTUATORS-1:0]                pwm_out
);
    localparam MODE1_LANES = (NUM_LANES >= 2) ? (NUM_LANES / 2) : 1;
    localparam MODE2_LANES = (NUM_LANES >= 4) ? (NUM_LANES / 4) : 1;
    localparam MODE3_LANES = (NUM_LANES >= 8) ? (NUM_LANES / 8) : 1;

    reg [DATA_WIDTH-1:0] actuator_duty_cycles [0:NUM_ACTUATORS-1];
    wire update_en;
    integer k;

    reg duty_update_toggle;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            duty_update_toggle <= 1'b0;
        end else if (update_en) begin
            duty_update_toggle <= ~duty_update_toggle;
        end
    end

    reg [2:0] bank;
    reg [NUM_ACTUATORS-1:0] actuator_active_mask;
    always @(*) begin
        if (NUM_ACTUATORS == 16) begin
            case (mode)
                2'd0: actuator_active_mask = 16'hFFFF;
                2'd1: actuator_active_mask = (bank[0] == 1'b0) ? 16'h00FF : 16'hFF00;
                2'd2: begin
                    case (bank[1:0])
                        2'd0: actuator_active_mask = 16'h000F;
                        2'd1: actuator_active_mask = 16'h00F0;
                        2'd2: actuator_active_mask = 16'h0F00;
                        2'd3: actuator_active_mask = 16'hF000;
                    endcase
                end
                2'd3: begin
                    case (bank[2:0])
                        3'd0: actuator_active_mask = 16'h0003;
                        3'd1: actuator_active_mask = 16'h000C;
                        3'd2: actuator_active_mask = 16'h0030;
                        3'd3: actuator_active_mask = 16'h00C0;
                        3'd4: actuator_active_mask = 16'h0300;
                        3'd5: actuator_active_mask = 16'h0C00;
                        3'd6: actuator_active_mask = 16'h3000;
                        3'd7: actuator_active_mask = 16'hC000;
                    endcase
                end
            endcase
        end else if (NUM_ACTUATORS == 4) begin
            if (mode[0] == 1'b0) begin
                actuator_active_mask = 4'hF;
            end else begin
                actuator_active_mask = (bank[0] == 1'b0) ? 4'h3 : 4'hC;
            end
        end else begin
            actuator_active_mask = {NUM_ACTUATORS{1'b1}};
        end
    end

    // sensor_sel is kept for interface compatibility with the original 256-channel design.
    assign update_en = data_valid && !freeze;

    generate
        if (NUM_ACTUATORS == 16) begin : ACT_16
            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    bank <= 3'd0;
                    for (k = 0; k < 16; k = k + 1) begin
                        actuator_duty_cycles[k] <= {DATA_WIDTH{1'b0}};
                    end
                end else if (update_en) begin
                    case (mode)
                        2'd0: begin
                            // Mode 0: 16x16 (16 lanes, 1 sample/lane)
                            actuator_duty_cycles[0]  <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                            actuator_duty_cycles[1]  <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                            actuator_duty_cycles[2]  <= digital_data[2*DATA_WIDTH +: DATA_WIDTH];
                            actuator_duty_cycles[3]  <= digital_data[3*DATA_WIDTH +: DATA_WIDTH];
                            actuator_duty_cycles[4]  <= digital_data[4*DATA_WIDTH +: DATA_WIDTH];
                            actuator_duty_cycles[5]  <= digital_data[5*DATA_WIDTH +: DATA_WIDTH];
                            actuator_duty_cycles[6]  <= digital_data[6*DATA_WIDTH +: DATA_WIDTH];
                            actuator_duty_cycles[7]  <= digital_data[7*DATA_WIDTH +: DATA_WIDTH];
                            actuator_duty_cycles[8]  <= digital_data[8*DATA_WIDTH +: DATA_WIDTH];
                            actuator_duty_cycles[9]  <= digital_data[9*DATA_WIDTH +: DATA_WIDTH];
                            actuator_duty_cycles[10] <= digital_data[10*DATA_WIDTH +: DATA_WIDTH];
                            actuator_duty_cycles[11] <= digital_data[11*DATA_WIDTH +: DATA_WIDTH];
                            actuator_duty_cycles[12] <= digital_data[12*DATA_WIDTH +: DATA_WIDTH];
                            actuator_duty_cycles[13] <= digital_data[13*DATA_WIDTH +: DATA_WIDTH];
                            actuator_duty_cycles[14] <= digital_data[14*DATA_WIDTH +: DATA_WIDTH];
                            actuator_duty_cycles[15] <= digital_data[15*DATA_WIDTH +: DATA_WIDTH];
                            bank <= 3'd0;
                        end
                        2'd1: begin
                            // Mode 1: 32x8 (8 lanes, 2 samples/lane)
                            if (bank == 3'd0) begin
                                actuator_duty_cycles[0] <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[1] <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[2] <= digital_data[2*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[3] <= digital_data[3*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[4] <= digital_data[4*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[5] <= digital_data[5*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[6] <= digital_data[6*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[7] <= digital_data[7*DATA_WIDTH +: DATA_WIDTH];
                                bank <= 3'd1;
                            end else begin
                                actuator_duty_cycles[8]  <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[9]  <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[10] <= digital_data[2*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[11] <= digital_data[3*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[12] <= digital_data[4*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[13] <= digital_data[5*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[14] <= digital_data[6*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[15] <= digital_data[7*DATA_WIDTH +: DATA_WIDTH];
                                bank <= 3'd0;
                            end
                        end
                        2'd2: begin
                            // Mode 2: 64x4 (4 lanes, 4 samples/lane)
                            if (bank == 3'd0) begin
                                actuator_duty_cycles[0] <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[1] <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[2] <= digital_data[2*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[3] <= digital_data[3*DATA_WIDTH +: DATA_WIDTH];
                                bank <= 3'd1;
                            end else if (bank == 3'd1) begin
                                actuator_duty_cycles[4] <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[5] <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[6] <= digital_data[2*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[7] <= digital_data[3*DATA_WIDTH +: DATA_WIDTH];
                                bank <= 3'd2;
                            end else if (bank == 3'd2) begin
                                actuator_duty_cycles[8]  <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[9]  <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[10] <= digital_data[2*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[11] <= digital_data[3*DATA_WIDTH +: DATA_WIDTH];
                                bank <= 3'd3;
                            end else begin
                                actuator_duty_cycles[12] <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[13] <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[14] <= digital_data[2*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[15] <= digital_data[3*DATA_WIDTH +: DATA_WIDTH];
                                bank <= 3'd0;
                            end
                        end
                        2'd3: begin
                            // Mode 3: 128x2 (2 lanes, 8 samples/lane)
                            if (bank == 3'd0) begin
                                actuator_duty_cycles[0] <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[1] <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                                bank <= 3'd1;
                            end else if (bank == 3'd1) begin
                                actuator_duty_cycles[2] <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[3] <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                                bank <= 3'd2;
                            end else if (bank == 3'd2) begin
                                actuator_duty_cycles[4] <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[5] <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                                bank <= 3'd3;
                            end else if (bank == 3'd3) begin
                                actuator_duty_cycles[6] <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[7] <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                                bank <= 3'd4;
                            end else if (bank == 3'd4) begin
                                actuator_duty_cycles[8]  <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[9]  <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                                bank <= 3'd5;
                            end else if (bank == 3'd5) begin
                                actuator_duty_cycles[10] <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[11] <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                                bank <= 3'd6;
                            end else if (bank == 3'd6) begin
                                actuator_duty_cycles[12] <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[13] <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                                bank <= 3'd7;
                            end else begin
                                actuator_duty_cycles[14] <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                                actuator_duty_cycles[15] <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                                bank <= 3'd0;
                            end
                        end
                    endcase
                end
            end
        end else if (NUM_ACTUATORS == 4) begin : ACT_4
            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    bank <= 1'b0;
                    for (k = 0; k < 4; k = k + 1) begin
                        actuator_duty_cycles[k] <= {DATA_WIDTH{1'b0}};
                    end
                end else if (update_en) begin
                    if (mode[0] == 1'b0) begin
                        // Mode 0: 4x4
                        actuator_duty_cycles[0] <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                        actuator_duty_cycles[1] <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                        actuator_duty_cycles[2] <= digital_data[2*DATA_WIDTH +: DATA_WIDTH];
                        actuator_duty_cycles[3] <= digital_data[3*DATA_WIDTH +: DATA_WIDTH];
                        bank <= 1'b0;
                    end else begin
                        // Mode 1: 2x8
                        if (bank == 1'b0) begin
                            actuator_duty_cycles[0] <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                            actuator_duty_cycles[1] <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                            bank <= 1'b1;
                        end else begin
                            actuator_duty_cycles[2] <= digital_data[0*DATA_WIDTH +: DATA_WIDTH];
                            actuator_duty_cycles[3] <= digital_data[1*DATA_WIDTH +: DATA_WIDTH];
                            bank <= 1'b0;
                        end
                    end
                end
            end
        end else begin : ACT_OTHER
            // Fallback for other parameter selections
            always @(posedge clk or posedge rst) begin
                if (rst) begin
                    for (k = 0; k < NUM_ACTUATORS; k = k + 1) begin
                        actuator_duty_cycles[k] <= {DATA_WIDTH{1'b0}};
                    end
                end else if (update_en) begin
                    for (k = 0; k < NUM_ACTUATORS; k = k + 1) begin
                        actuator_duty_cycles[k] <= digital_data[k*DATA_WIDTH +: DATA_WIDTH];
                    end
                end
            end
        end
    endgenerate
    genvar i_pwm;
    generate
        for (i_pwm = 0; i_pwm < NUM_ACTUATORS; i_pwm = i_pwm + 1) begin : PWM_GEN
            actuator_pwm_gen #(.DATA_WIDTH(DATA_WIDTH)) pwm_inst (
                .clk_pwm            (clk_pwm),
                .rst                (rst),
                .duty_cycle_in      (actuator_duty_cycles[i_pwm]),
                .duty_update_toggle (duty_update_toggle),
                .freeze             (freeze),
                .active             (actuator_active_mask[i_pwm]),
                .pwm_out            (pwm_out[i_pwm])
            );
        end
    endgenerate

endmodule


// =======================================================
// ACTUATOR PWM GENERATOR
// =======================================================
module actuator_pwm_gen #(
    parameter DATA_WIDTH = 8
) (
    input  wire                  clk_pwm,
    input  wire                  rst,
    input  wire [DATA_WIDTH-1:0] duty_cycle_in,
    input  wire                  duty_update_toggle,
    input  wire                  freeze,
    input  wire                  active,
    output wire                  pwm_out
);
    reg [DATA_WIDTH-1:0] pwm_duty;
    reg [DATA_WIDTH-1:0] pwm_counter;

    // Toggle synchronizer to cross duty_cycle_in from clk to clk_pwm domain
    (* ASYNC_REG = "true" *) reg [2:0] toggle_sync;
    always @(posedge clk_pwm or posedge rst) begin
        if (rst) begin
            toggle_sync <= 3'b000;
        end else begin
            toggle_sync <= {toggle_sync[1:0], duty_update_toggle};
        end
    end

    wire update_pulsed = (toggle_sync[2] != toggle_sync[1]);
    reg [DATA_WIDTH-1:0] duty_sync_reg;

    always @(posedge clk_pwm or posedge rst) begin
        if (rst) begin
            duty_sync_reg <= {DATA_WIDTH{1'b0}};
        end else if (update_pulsed) begin
            duty_sync_reg <= duty_cycle_in;
        end
    end

    // Synchronize the external freeze signal to clk_pwm domain to prevent CDC metastability
    (* ASYNC_REG = "true" *) reg [1:0] freeze_sync;
    always @(posedge clk_pwm or posedge rst) begin
        if (rst) begin
            freeze_sync <= 2'b00;
        end else begin
            freeze_sync <= {freeze_sync[0], freeze};
        end
    end
    wire freeze_pwm = freeze_sync[1];

    // Synchronize the active mask signal to clk_pwm domain to prevent CDC metastability
    (* ASYNC_REG = "true" *) reg [1:0] active_sync;
    always @(posedge clk_pwm or posedge rst) begin
        if (rst) begin
            active_sync <= 2'b00;
        end else begin
            active_sync <= {active_sync[0], active};
        end
    end
    wire active_pwm = active_sync[1];

    // Clock gating control signal
    wire clk_en = active_pwm && !freeze_pwm;
    wire gated_clk_pwm;

`ifdef SYNTHESIS
    sky130_fd_sc_hd__dlclkp_1 clk_gate_inst (
        .CLK(clk_pwm),
        .GATE(clk_en),
        .GCLK(gated_clk_pwm)
    );
`else
    `ifdef __YOSYS__
    sky130_fd_sc_hd__dlclkp_1 clk_gate_inst (
        .CLK(clk_pwm),
        .GATE(clk_en),
        .GCLK(gated_clk_pwm)
    );
    `else
    reg latch_en;
    always @(clk_pwm or clk_en) begin
        if (!clk_pwm)
            latch_en <= clk_en;
    end
    assign gated_clk_pwm = clk_pwm & latch_en;
    `endif
`endif

    reg pwm_out_reg;

    // The PWM block uses gated_clk_pwm as the timing reference.
    // Duty updates are accepted/latched only at the start of a PWM period (pwm_counter == 0).
    always @(posedge gated_clk_pwm or posedge rst) begin
        if (rst) begin
            pwm_duty    <= {DATA_WIDTH{1'b0}};
            pwm_counter <= {DATA_WIDTH{1'b0}};
            pwm_out_reg <= 1'b0;
        end else begin
            if (pwm_counter == {DATA_WIDTH{1'b0}}) begin
                pwm_duty <= duty_sync_reg;
            end
            pwm_out_reg <= (pwm_counter < pwm_duty);
            pwm_counter <= pwm_counter + {{DATA_WIDTH-1{1'b0}}, 1'b1};
        end
    end

    // Combinational mask to force output to 0 immediately when active_pwm goes low or freeze_pwm is asserted
    assign pwm_out = pwm_out_reg && active_pwm && !freeze_pwm;
endmodule


`ifdef SYNTHESIS
`define DEFINE_BLACKBOX_STUB
`endif
`ifdef __YOSYS__
`define DEFINE_BLACKBOX_STUB
`endif

`ifdef DEFINE_BLACKBOX_STUB
(* blackbox *)
module sky130_fd_sc_hd__dlclkp_1 (
    input  wire CLK,
    input  wire GATE,
    output wire GCLK
);
endmodule
`endif


