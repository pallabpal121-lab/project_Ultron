`timescale 1ns/1ps

// =======================================================
// TOP-LEVEL ASIC MODULE
// =======================================================
module asic (
    input  wire        clk,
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
    output wire [3:0]  pwm_out,
    output wire        data_ack   // Pulses high for one clk when duty cycles are latched
);
    wire [3:0]  f_out_w;
    wire        mode_out_w;
    wire        data_ack_w;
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
        .rst          (rst),
        .mode         (mode_out_w),
        .f_clk        (f_out_w),
        .data_valid   (data_valid),
        .digital_data (digital_data),
        .freeze       (freeze),
        .pwm_out      (pwm_out),
        .data_ack     (data_ack_w)
    );

    assign sensor_sel = sensor_sel_w;
    assign data_ack   = data_ack_w;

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

    clk_prescaler u_prescaler (
        .clk  (clk),
        .rst  (rst),
        .taps (clk_taps)
    );

    reg [1:0] sel_reg [0:3];
    integer k;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (k = 0; k < 4; k = k + 1)
                sel_reg[k] <= 2'd0;
            mode_out <= 1'b0;
        end else begin
            if (cfg_wr)
                sel_reg[lane_sel] <= f_sel;
            if (mode_wr)
                mode_out <= mode_in;
        end
    end

    assign f_out[0] = freeze ? 1'b0 : clk_taps[sel_reg[0]];
    assign f_out[1] = freeze ? 1'b0 : clk_taps[sel_reg[1]];
    assign f_out[2] = freeze ? 1'b0 : clk_taps[sel_reg[2]];
    assign f_out[3] = freeze ? 1'b0 : clk_taps[sel_reg[3]];

endmodule


// =======================================================
// CLOCK PRESCALER (formerly f_div4)
// Free-running 4-bit counter. Each taps[i] toggles at
// clk / 2^(i+1), providing 4 selectable sub-clock rates:
//   taps[0] = clk/2, taps[1] = clk/4,
//   taps[2] = clk/8, taps[3] = clk/16
// =======================================================
module clk_prescaler (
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
    wire en_4x4;
    wire en_2x8;
    wire [15:0] sel4_cat;
    wire [15:0] sel8_cat;

    assign en_4x4 = (mode == 1'b0);
    assign en_2x8 = (mode == 1'b1);

    // 4 x 4 configuration
    genvar g4;
    generate
        for (g4 = 0; g4 < 4; g4 = g4 + 1) begin : G4
            wire [3:0] sel_local;
            addr_type_4 U4 (
                .clk        (f_clk[g4]),
                .rst        (rst),
                .en         (en_4x4),
                .sensor_sel (sel_local)
            );
            assign sel4_cat[g4*4 +: 4] = sel_local;
        end
    endgenerate

    // 2 x 8 configuration
    genvar g8;
    generate
        for (g8 = 0; g8 < 2; g8 = g8 + 1) begin : G8
            wire [7:0] sel_local;
            addr_type_8 U8 (
                .clk        (f_clk[g8]),
                .rst        (rst),
                .en         (en_2x8),
                .sensor_sel (sel_local)
            );
            assign sel8_cat[g8*8 +: 8] = sel_local;
        end
    endgenerate

    assign sensor_sel = (mode == 1'b0) ? sel4_cat : sel8_cat;

endmodule


module addr_type_4 (
    input              clk,
    input              rst,
    input              en,
    output reg [3:0]   sensor_sel
);
    reg [1:0] cnt;
    
    always @(posedge clk or posedge rst) begin
        if (rst)
            cnt <= 2'd0;
        else if (en)
            cnt <= (cnt == 2'd3) ? 2'd0 : (cnt + 2'd1);
    end
    
    always @(posedge clk or posedge rst) begin
        if (rst)
            sensor_sel <= 4'b0;
        else if (en)
            sensor_sel <= (4'b1 << cnt);
        else
            sensor_sel <= 4'b0;
    end
endmodule


module addr_type_8 (
    input              clk,
    input              rst,
    input              en,
    output reg [7:0]   sensor_sel
);
    reg [2:0] cnt;
    
    always @(posedge clk or posedge rst) begin
        if (rst)
            cnt <= 3'd0;
        else if (en)
            cnt <= (cnt == 3'd7) ? 3'd0 : (cnt + 3'd1);
    end
    
    always @(posedge clk or posedge rst) begin
        if (rst)
            sensor_sel <= 8'b0;
        else if (en)
            sensor_sel <= (8'b1 << cnt);
        else
            sensor_sel <= 8'b0;
    end
endmodule


// =======================================================
// ACTUATOR BLOCK - FIXED FOR VIVADO
// =======================================================
module reconfigurable_signal_fixed_actuators(
    input  wire        clk,
    input  wire        rst,
    input  wire        mode,
    input  wire [3:0]  f_clk,
    input  wire        data_valid,
    input  wire [31:0] digital_data,
    input  wire        freeze,
    output wire [3:0]  pwm_out,
    output reg         data_ack   // One-cycle pulse when duty cycles are latched
);

    reg [7:0] actuator_duty_cycles [0:3];
    reg bank;
    wire update_en;
    integer k;

    assign update_en = data_valid && !freeze;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            bank     <= 1'b0;
            data_ack <= 1'b0;
            for (k = 0; k < 4; k = k + 1) 
                actuator_duty_cycles[k] <= 8'd0;
        end else if (update_en) begin
            data_ack <= 1'b1;
            if (mode == 1'b0) begin
                // Mode 0 (4x4): All four 8-bit duty cycles packed into
                // one 32-bit word. Each byte maps directly to one lane:
                //   [7:0]   -> actuator 0 (pressure U2 >> 4)
                //   [15:8]  -> actuator 1 (pressure U1 >> 4)
                //   [23:16] -> actuator 2 (temperature U2 >> 4)
                //   [31:24] -> actuator 3 (temperature U1 >> 4)
                actuator_duty_cycles[0] <= digital_data[7:0];
                actuator_duty_cycles[1] <= digital_data[15:8];
                actuator_duty_cycles[2] <= digital_data[23:16];
                actuator_duty_cycles[3] <= digital_data[31:24];
                bank <= 1'b0;
            end else begin
                // Mode 1 (2x8): Two banks alternate to fill four actuators.
                // Cross-bank mapping deliberately pairs pressure (low bytes)
                // with temperature (high bytes) in each transfer:
                //   Bank 0: [7:0]   -> actuator 0,  [23:16] -> actuator 1
                //   Bank 1: [15:8]  -> actuator 2,  [31:24] -> actuator 3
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
        end else begin
            data_ack <= 1'b0;
        end
    end

    // PWM 0
    wire clk0;
    assign clk0 = f_clk[0];
    actuator_pwm_gen pwm0 (
        .clk           (clk),
        .rst           (rst),
        .actuator_clk  (clk0),
        .duty_cycle_in (actuator_duty_cycles[0]),
        .freeze        (freeze),
        .pwm_out       (pwm_out[0])
    );

    // PWM 1
    wire clk1;
    assign clk1 = f_clk[1];
    actuator_pwm_gen pwm1 (
        .clk           (clk),
        .rst           (rst),
        .actuator_clk  (clk1),
        .duty_cycle_in (actuator_duty_cycles[1]),
        .freeze        (freeze),
        .pwm_out       (pwm_out[1])
    );

    // PWM 2
    wire clk2;
    assign clk2 = (mode == 1'b0) ? f_clk[2] : f_clk[0];
    actuator_pwm_gen pwm2 (
        .clk           (clk),
        .rst           (rst),
        .actuator_clk  (clk2),
        .duty_cycle_in (actuator_duty_cycles[2]),
        .freeze        (freeze),
        .pwm_out       (pwm_out[2])
    );

    // PWM 3
    wire clk3;
    assign clk3 = (mode == 1'b0) ? f_clk[3] : f_clk[1];
    actuator_pwm_gen pwm3 (
        .clk           (clk),
        .rst           (rst),
        .actuator_clk  (clk3),
        .duty_cycle_in (actuator_duty_cycles[3]),
        .freeze        (freeze),
        .pwm_out       (pwm_out[3])
    );

endmodule


// =======================================================
// ACTUATOR PWM GENERATOR
// =======================================================
module actuator_pwm_gen (
    input  wire       clk,
    input  wire       rst,
    input  wire       actuator_clk,
    input  wire [7:0] duty_cycle_in,
    input  wire       freeze,
    output reg        pwm_out
);
    reg [7:0] pwm_duty;
    reg [2:0] act_clk_sync;
    reg [7:0] pwm_counter;
    wire actuator_clk_edge;
    
    // Latch duty cycle only at PWM period boundary (counter == 0)
    // to prevent mid-period glitches when duty_cycle_in changes.
    always @(posedge clk or posedge rst) begin
        if (rst)
            pwm_duty <= 8'd0;
        else if (freeze)
            pwm_duty <= 8'd0;
        else if (actuator_clk_edge && (pwm_counter == 8'd0))
            pwm_duty <= duty_cycle_in;
    end

    always @(posedge clk or posedge rst) begin
        if (rst) 
            act_clk_sync <= 3'b000;
        else     
            act_clk_sync <= {act_clk_sync[1:0], actuator_clk};
    end
    
    assign actuator_clk_edge = (act_clk_sync[2:1] == 2'b01);

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pwm_counter <= 8'd0;
            pwm_out     <= 1'b0;
        end else if (freeze) begin
            pwm_counter <= 8'd0;
            pwm_out     <= 1'b0;
        end else if (actuator_clk_edge) begin
            pwm_counter <= pwm_counter + 8'd1;
            pwm_out     <= (pwm_counter < pwm_duty);
        end
    end
endmodule