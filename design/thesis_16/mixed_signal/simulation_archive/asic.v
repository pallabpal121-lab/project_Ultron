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
    wire [3:0]  f_out_w;
    wire        mode_out_w;
    wire [15:0] sensor_sel_w;

    controller u_ctrl (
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

    reconfigurable_sensor_system_16 u_sensor (
        .f_clk      (f_out_w),
        .rst        (rst),
        .mode       (mode_out_w),
        .sensor_sel (sensor_sel_w)
    );

    reconfigurable_signal_fixed_actuators u_actuators (
        .clk          (clk),
        .clk_pwm      (clk_pwm),
        .rst          (rst),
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
    output wire [3:0]  f_out
);
    wire [3:0] clk_taps;

    f_div4 u_div4 (
        .clk  (clk),
        .rst  (rst),
        .taps (clk_taps)
    );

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

    genvar g;
    generate
        for (g = 0; g < 4; g = g + 1) begin : CLK_GATE
            wire lane_active = (g < 2) ? 1'b1 : (mode_out == 1'b0);
            wire clk_en = !(freeze || !lane_active);
            wire gated_f_clk;
            
            wire clk_source = (g == 0) ? clk_taps[sel_reg_0] :
                              (g == 1) ? clk_taps[sel_reg_1] :
                              (g == 2) ? clk_taps[sel_reg_2] :
                                         clk_taps[sel_reg_3];

`ifdef SYNTHESIS
            sky130_fd_sc_hd__dlclkp_1 clk_gate_inst (
                .CLK(clk_source),
                .GATE(clk_en),
                .GCLK(gated_f_clk)
            );
`else
    `ifdef __YOSYS__
            sky130_fd_sc_hd__dlclkp_1 clk_gate_inst (
                .CLK(clk_source),
                .GATE(clk_en),
                .GCLK(gated_f_clk)
            );
    `else
            reg latch_en;
            always @(clk_source or clk_en) begin
                if (!clk_source)
                    latch_en <= clk_en;
            end
            assign gated_f_clk = clk_source & latch_en;
    `endif
`endif

            assign f_out[g] = gated_f_clk;
        end
    endgenerate

endmodule


// =======================================================
// 4-BIT CLOCK DIVIDER
// =======================================================
module f_div4 (
    input  wire       clk,
    input  wire       rst,
    output reg  [3:0] taps
);
    always @(posedge clk or posedge rst) begin
        if (rst) 
            taps <= 4'd0;
        else     
            taps <= taps + 4'd1;
    end
endmodule


// =======================================================
// RECONFIGURABLE SENSOR SYSTEM
// =======================================================
module reconfigurable_sensor_system_16(
    input  [3:0]   f_clk,
    input          rst,
    input          mode,
    output [15:0]  sensor_sel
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
                .clk        (f_clk[g0]),
                .rst        (rst),
                .en         (en_m0),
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
                .clk        (f_clk[g1]),
                .rst        (rst),
                .en         (en_m1),
                .sensor_sel (sel_local)
            );
            genvar i1;
            for (i1 = 0; i1 < S0; i1 = i1 + 1) begin : MAP1
                assign sel_m1[S0 * g1 + i1]     = sel_local[2 * i1];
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
// ACTUATOR BLOCK - FIXED FOR VIVADO
// =======================================================
module reconfigurable_signal_fixed_actuators(
    input  wire        clk,
    input  wire        clk_pwm,
    input  wire        rst,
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
    wire update_en;
    integer k;

    assign update_en = data_valid && !freeze;

    reg duty_update_toggle;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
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

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            bank <= 1'b0;
            for (k = 0; k < 4; k = k + 1) 
                actuator_duty_cycles[k] <= 8'd0;
        end else if (update_en) begin
            if (mode == 1'b0) begin
                // Mode 0: 4x4
                actuator_duty_cycles[0] <= digital_data[7:0];
                actuator_duty_cycles[1] <= digital_data[15:8];
                actuator_duty_cycles[2] <= digital_data[23:16];
                actuator_duty_cycles[3] <= digital_data[31:24];
                bank <= 1'b0;
            end else begin
                // Mode 1: 2x8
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

    // Declare wires for monitor compatibility
    /* verilator lint_off UNUSEDSIGNAL */
    wire clk0 = clk_pwm;
    wire clk1 = clk_pwm;
    wire clk2 = clk_pwm;
    wire clk3 = clk_pwm;
    /* verilator lint_on UNUSEDSIGNAL */

    genvar i_pwm;
    generate
        for (i_pwm = 0; i_pwm < 4; i_pwm = i_pwm + 1) begin : PWM_GEN
            actuator_pwm_gen pwm_inst (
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
module actuator_pwm_gen (
    input  wire       clk_pwm,
    input  wire       rst,
    input  wire [7:0] duty_cycle_in,
    input  wire       duty_update_toggle,
    input  wire       freeze,
    input  wire       active,
    output wire       pwm_out
);
    reg [7:0] pwm_duty;
    reg [7:0] pwm_counter;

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
    reg [7:0] duty_sync_reg;

    always @(posedge clk_pwm or posedge rst) begin
        if (rst) begin
            duty_sync_reg <= 8'd0;
        end else if (update_pulsed) begin
            duty_sync_reg <= duty_cycle_in;
        end
    end

    // Synchronize the external freeze signal to clk_pwm domain
    (* ASYNC_REG = "true" *) reg [1:0] freeze_sync;
    always @(posedge clk_pwm or posedge rst) begin
        if (rst) begin
            freeze_sync <= 2'b00;
        end else begin
            freeze_sync <= {freeze_sync[0], freeze};
        end
    end
    wire freeze_pwm = freeze_sync[1];

    // Synchronize the active mask signal to clk_pwm domain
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

    // Gated clock for the counter and duty registers
    always @(posedge gated_clk_pwm or posedge rst) begin
        if (rst) begin
            pwm_duty    <= 8'd0;
            pwm_counter <= 8'd0;
            pwm_out_reg <= 1'b0;
        end else begin
            if (pwm_counter == 8'd0) begin
                pwm_duty <= duty_sync_reg;
            end
            pwm_out_reg <= (pwm_counter < pwm_duty);
            pwm_counter <= pwm_counter + 8'd1;
        end
    end

    // Combinational mask to force output to 0 immediately when deactivated or frozen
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
