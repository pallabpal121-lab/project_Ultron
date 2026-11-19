`timescale 1ns/1ps
/* verilator lint_off DECLFILENAME */

// =======================================================
// TOP-LEVEL ASIC MODULE
// =======================================================
module asic (
    input  wire        clk,
    input  wire        clk_pwm,
    input  wire        rst,
    input  wire        cfg_wr,
    input  wire [1:0]  lane_sel,
    input  wire [1:0]  f_sel,
    input  wire        mode_wr,
    input  wire        mode_in,
    input  wire        data_valid,
    input  wire [31:0] digital_data,
    input  wire        freeze,
    output wire [15:0] sensor_sel,
    output wire [3:0]  pwm_out
);
    // Reset synchronizers (2-stage async assert, sync deassert)
    (* ASYNC_REG = "true" *) reg rst_clk_sync1, rst_clk_sync2;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            rst_clk_sync1 <= 1'b1;
            rst_clk_sync2 <= 1'b1;
        end else begin
            rst_clk_sync1 <= 1'b0;
            rst_clk_sync2 <= rst_clk_sync1;
        end
    end
    wire rst_clk = rst_clk_sync2;

    (* ASYNC_REG = "true" *) reg rst_pwm_sync1, rst_pwm_sync2;
    always @(posedge clk_pwm or posedge rst) begin
        if (rst) begin
            rst_pwm_sync1 <= 1'b1;
            rst_pwm_sync2 <= 1'b1;
        end else begin
            rst_pwm_sync1 <= 1'b0;
            rst_pwm_sync2 <= rst_pwm_sync1;
        end
    end
    wire rst_pwm = rst_pwm_sync2;

    wire [3:0]  lane_tick_en_w;
    wire [3:0]  f_out_w;
    wire        mode_out_w;
    wire [15:0] sensor_sel_w;

    controller u_ctrl (
        .clk          (clk),
        .rst          (rst_clk),
        .cfg_wr       (cfg_wr),
        .lane_sel     (lane_sel),
        .f_sel        (f_sel),
        .mode_wr      (mode_wr),
        .mode_in      (mode_in),
        .mode_out     (mode_out_w),
        .freeze       (freeze),
        .lane_tick_en (lane_tick_en_w),
        .f_out        (f_out_w)
    );

    reconfigurable_sensor_system_16 u_sensor (
        .clk          (clk),
        .rst          (rst_clk),
        .mode         (mode_out_w),
        .lane_tick_en (lane_tick_en_w),
        .sensor_sel   (sensor_sel_w)
    );

    reconfigurable_signal_fixed_actuators u_actuators (
        .clk          (clk),
        .clk_pwm      (clk_pwm),
        .rst_clk      (rst_clk),
        .rst_pwm      (rst_pwm),
        .mode         (mode_out_w),
        .f_clk        (f_out_w),
        .data_valid   (data_valid),
        .digital_data (digital_data),
        .freeze       (freeze),
        .pwm_out      (pwm_out)
    );

    assign sensor_sel = sensor_sel_w;

endmodule


// =======================================================
// CONTROLLER
// =======================================================
module controller(
    input  wire        clk,
    input  wire        rst,
    input  wire        cfg_wr,
    input  wire [1:0]  lane_sel,
    input  wire [1:0]  f_sel,
    input  wire        mode_wr,
    input  wire        mode_in,
    output reg         mode_out,
    input  wire        freeze,
    output wire [3:0]  lane_tick_en,
    output wire [3:0]  f_out
);
    reg [3:0] clk_div_cnt;
    always @(posedge clk or posedge rst) begin
        if (rst)
            clk_div_cnt <= 4'd0;
        else
            clk_div_cnt <= clk_div_cnt + 4'd1;
    end

    reg [1:0] sel_reg_0;
    reg [1:0] sel_reg_1;
    reg [1:0] sel_reg_2;
    reg [1:0] sel_reg_3;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            sel_reg_0 <= 2'd0;
            sel_reg_1 <= 2'd0;
            sel_reg_2 <= 2'd0;
            sel_reg_3 <= 2'd0;
            mode_out  <= 1'b0;
        end else begin
            if (cfg_wr) begin
                case (lane_sel)
                    2'd0: sel_reg_0 <= f_sel;
                    2'd1: sel_reg_1 <= f_sel;
                    2'd2: sel_reg_2 <= f_sel;
                    2'd3: sel_reg_3 <= f_sel;
                endcase
            end
            if (mode_wr)
                mode_out <= mode_in;
        end
    end

    // Enable ticks for each frequency division tap (single-cycle pulses)
    wire tick_tap0 = (clk_div_cnt[0] == 1'b0);
    wire tick_tap1 = (clk_div_cnt[1:0] == 2'b00);
    wire tick_tap2 = (clk_div_cnt[2:0] == 3'b000);
    wire tick_tap3 = (clk_div_cnt[3:0] == 4'b0000);

    wire [3:0] taps = clk_div_cnt;

    genvar g;
    generate
        for (g = 0; g < 4; g = g + 1) begin : LANE_CTRL
            wire [1:0] sel = (g == 0) ? sel_reg_0 :
                             (g == 1) ? sel_reg_1 :
                             (g == 2) ? sel_reg_2 :
                                        sel_reg_3;

            wire lane_active = (g < 2) ? 1'b1 : (mode_out == 1'b0);

            wire tick = (sel == 2'd0) ? tick_tap0 :
                        (sel == 2'd1) ? tick_tap1 :
                        (sel == 2'd2) ? tick_tap2 :
                                        tick_tap3;

            assign lane_tick_en[g] = tick && lane_active && !freeze;
            assign f_out[g] = taps[sel] & lane_active & !freeze;
        end
    endgenerate

endmodule


// =======================================================
// RECONFIGURABLE SENSOR SYSTEM
// =======================================================
module reconfigurable_sensor_system_16(
    input  wire        clk,
    input  wire        rst,
    input  wire        mode,
    input  wire [3:0]  lane_tick_en,
    output wire [15:0] sensor_sel
);
    localparam S0 = 4;
    localparam W0 = 2;

    localparam L1 = 2;
    localparam S1 = 8;
    localparam W1 = 3;

    // Mode 0: L0 active lanes, each scanning S0 sensors
    wire en_m0 = (mode == 1'b0);
    wire [15:0] sel_m0;
    genvar g0;
    generate
        for (g0 = 0; g0 < S0; g0 = g0 + 1) begin : G0
            wire [3:0] sel_local;
            addr_counter #(.WIDTH(W0), .MAX_COUNT(S0-1)) U0 (
                .clk        (clk),
                .rst        (rst),
                .mode_en    (en_m0),
                .tick_en    (lane_tick_en[g0]),
                .sensor_sel (sel_local)
            );
            assign sel_m0[g0*S0 +: S0] = sel_local;
        end
    endgenerate

    // Mode 1: L1 active lanes, each scanning S1 sensors
    wire en_m1 = (mode == 1'b1);
    wire [15:0] sel_m1;
    genvar g1;
    generate
        for (g1 = 0; g1 < L1; g1 = g1 + 1) begin : G1
            wire [7:0] sel_local;
            addr_counter #(.WIDTH(W1), .MAX_COUNT(S1-1)) U1 (
                .clk        (clk),
                .rst        (rst),
                .mode_en    (en_m1),
                .tick_en    (lane_tick_en[g1]),
                .sensor_sel (sel_local)
            );

            genvar i1;
            for (i1 = 0; i1 < S0; i1 = i1 + 1) begin : MAP1
                assign sel_m1[S0 * g1 + i1]         = sel_local[2 * i1];
                assign sel_m1[S0 * (g1 + L1) + i1] = sel_local[2 * i1 + 1];
            end
        end
    endgenerate

    assign sensor_sel = (mode == 1'b0) ? sel_m0 : sel_m1;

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
    input  wire              mode_en,
    input  wire              tick_en,
    output reg [MAX_COUNT:0] sensor_sel
);
    reg [WIDTH-1:0] cnt;
    
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            cnt        <= {WIDTH{1'b0}};
            sensor_sel <= {(MAX_COUNT+1){1'b0}};
        end else if (!mode_en) begin
            cnt        <= {WIDTH{1'b0}};
            sensor_sel <= {(MAX_COUNT+1){1'b0}};
        end else if (tick_en) begin
            cnt        <= (cnt == MAX_COUNT[WIDTH-1:0]) ? {WIDTH{1'b0}} : (cnt + {{WIDTH-1{1'b0}}, 1'b1});
            sensor_sel <= ({{MAX_COUNT{1'b0}}, 1'b1}) << cnt;
        end
    end
endmodule


// =======================================================
// ACTUATOR BLOCK
// =======================================================
module reconfigurable_signal_fixed_actuators(
    input  wire        clk,
    input  wire        clk_pwm,
    input  wire        rst_clk,
    input  wire        rst_pwm,
    input  wire        mode,
    /* verilator lint_off UNUSEDSIGNAL */
    input  wire [3:0]  f_clk,
    /* verilator lint_on UNUSEDSIGNAL */
    input  wire        data_valid,
    input  wire [31:0] digital_data,
    input  wire        freeze,
    output wire [3:0]  pwm_out
);

    reg [7:0] actuator_duty_cycles [0:3];
    reg bank;
    wire update_en = data_valid && !freeze;
    integer k;

    reg duty_update_toggle;
    always @(posedge clk or posedge rst_clk) begin
        if (rst_clk) begin
            duty_update_toggle <= 1'b0;
        end else if (update_en) begin
            duty_update_toggle <= ~duty_update_toggle;
        end
    end

    reg [3:0] actuator_active_mask;
    always @(*) begin
        if (mode == 1'b0) begin
            actuator_active_mask = 4'b1111;
        end else begin
            actuator_active_mask = (bank == 1'b0) ? 4'b0011 : 4'b1100;
        end
    end

    always @(posedge clk or posedge rst_clk) begin
        if (rst_clk) begin
            bank <= 1'b0;
            for (k = 0; k < 4; k = k + 1) 
                actuator_duty_cycles[k] <= 8'd0;
        end else if (update_en) begin
            if (mode == 1'b0) begin
                actuator_duty_cycles[0] <= digital_data[7:0];
                actuator_duty_cycles[1] <= digital_data[15:8];
                actuator_duty_cycles[2] <= digital_data[23:16];
                actuator_duty_cycles[3] <= digital_data[31:24];
                bank <= 1'b0;
            end else begin
                if (bank == 1'b0) begin
                    actuator_duty_cycles[0] <= digital_data[7:0];
                    actuator_duty_cycles[1] <= digital_data[23:16];
                    bank <= 1'b1;
                end else begin
                    actuator_duty_cycles[2] <= digital_data[15:8];
                    actuator_duty_cycles[3] <= digital_data[31:24];
                    bank <= 1'b0;
                end
            end
        end
    end

    // Toggle synchronizer to clk_pwm domain
    (* ASYNC_REG = "true" *) reg [2:0] toggle_sync;
    always @(posedge clk_pwm or posedge rst_pwm) begin
        if (rst_pwm) begin
            toggle_sync <= 3'b000;
        end else begin
            toggle_sync <= {toggle_sync[1:0], duty_update_toggle};
        end
    end
    wire update_pulsed = (toggle_sync[2] != toggle_sync[1]);

    // Freeze synchronizer to clk_pwm domain
    (* ASYNC_REG = "true" *) reg [1:0] freeze_sync;
    always @(posedge clk_pwm or posedge rst_pwm) begin
        if (rst_pwm) begin
            freeze_sync <= 2'b00;
        end else begin
            freeze_sync <= {freeze_sync[0], freeze};
        end
    end
    wire freeze_pwm = freeze_sync[1];

    // Active mask synchronizers to clk_pwm domain
    (* ASYNC_REG = "true" *) reg [1:0] active_sync_0;
    (* ASYNC_REG = "true" *) reg [1:0] active_sync_1;
    (* ASYNC_REG = "true" *) reg [1:0] active_sync_2;
    (* ASYNC_REG = "true" *) reg [1:0] active_sync_3;

    always @(posedge clk_pwm or posedge rst_pwm) begin
        if (rst_pwm) begin
            active_sync_0 <= 2'b00;
            active_sync_1 <= 2'b00;
            active_sync_2 <= 2'b00;
            active_sync_3 <= 2'b00;
        end else begin
            active_sync_0 <= {active_sync_0[0], actuator_active_mask[0]};
            active_sync_1 <= {active_sync_1[0], actuator_active_mask[1]};
            active_sync_2 <= {active_sync_2[0], actuator_active_mask[2]};
            active_sync_3 <= {active_sync_3[0], actuator_active_mask[3]};
        end
    end
    wire [3:0] active_pwm = {active_sync_3[1], active_sync_2[1], active_sync_1[1], active_sync_0[1]};

    genvar i_pwm;
    generate
        for (i_pwm = 0; i_pwm < 4; i_pwm = i_pwm + 1) begin : PWM_GEN
            actuator_pwm_gen pwm_inst (
                .clk_pwm            (clk_pwm),
                .rst_pwm            (rst_pwm),
                .duty_cycle_in      (actuator_duty_cycles[i_pwm]),
                .update_pulsed      (update_pulsed),
                .freeze_pwm         (freeze_pwm),
                .active_pwm         (active_pwm[i_pwm]),
                .pwm_out            (pwm_out[i_pwm])
            );
        end
    endgenerate

endmodule


// =======================================================
// ACTUATOR PWM GENERATOR
// =======================================================
module actuator_pwm_gen (
    input  wire       clk_pwm,
    input  wire       rst_pwm,
    input  wire [7:0] duty_cycle_in,
    input  wire       update_pulsed,
    input  wire       freeze_pwm,
    input  wire       active_pwm,
    output wire       pwm_out
);
    reg [7:0] pwm_duty;
    reg [7:0] pwm_counter;
    reg [7:0] duty_sync_reg;
    reg       pwm_out_reg;

    always @(posedge clk_pwm or posedge rst_pwm) begin
        if (rst_pwm) begin
            duty_sync_reg <= 8'd0;
        end else if (update_pulsed) begin
            duty_sync_reg <= duty_cycle_in;
        end
    end

    wire clk_en = active_pwm && !freeze_pwm;

    always @(posedge clk_pwm or posedge rst_pwm) begin
        if (rst_pwm) begin
            pwm_duty    <= 8'd0;
            pwm_counter <= 8'd0;
            pwm_out_reg <= 1'b0;
        end else if (clk_en) begin
            if (pwm_counter == 8'd0) begin
                pwm_duty <= duty_sync_reg;
            end
            pwm_out_reg <= (pwm_counter < pwm_duty);
            pwm_counter <= pwm_counter + 8'd1;
        end else begin
            pwm_out_reg <= 1'b0;
        end
    end

    assign pwm_out = pwm_out_reg && clk_en;
endmodule
