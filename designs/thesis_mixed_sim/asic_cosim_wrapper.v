`timescale 1ns/1ps

module asic_cosim_wrapper (
    input  wire clk,
    input  wire clk_pwm,
    input  wire rst,
    // ADC feedback inputs
    input  wire p_adc_u2_b4,
    input  wire p_adc_u2_b5,
    input  wire p_adc_u2_b6,
    input  wire p_adc_u2_b7,
    input  wire p_adc_u2_b8,
    input  wire p_adc_u2_b9,
    input  wire p_adc_u2_b10,
    input  wire p_adc_u2_b11,

    input  wire p_adc_u1_b4,
    input  wire p_adc_u1_b5,
    input  wire p_adc_u1_b6,
    input  wire p_adc_u1_b7,
    input  wire p_adc_u1_b8,
    input  wire p_adc_u1_b9,
    input  wire p_adc_u1_b10,
    input  wire p_adc_u1_b11,

    input  wire t_adc_u2_b4,
    input  wire t_adc_u2_b5,
    input  wire t_adc_u2_b6,
    input  wire t_adc_u2_b7,
    input  wire t_adc_u2_b8,
    input  wire t_adc_u2_b9,
    input  wire t_adc_u2_b10,
    input  wire t_adc_u2_b11,

    input  wire t_adc_u1_b4,
    input  wire t_adc_u1_b5,
    input  wire t_adc_u1_b6,
    input  wire t_adc_u1_b7,
    input  wire t_adc_u1_b8,
    input  wire t_adc_u1_b9,
    input  wire t_adc_u1_b10,
    input  wire t_adc_u1_b11,

    // 16 Mux outputs (0-7 for pressure, 8-15 for temperature)
    output wire sel0,
    output wire sel1,
    output wire sel2,
    output wire sel3,
    output wire sel4,
    output wire sel5,
    output wire sel6,
    output wire sel7,
    output wire sel8,
    output wire sel9,
    output wire sel10,
    output wire sel11,
    output wire sel12,
    output wire sel13,
    output wire sel14,
    output wire sel15,
    output wire mode,
    output wire mode_bar,

    // PWM outputs
    output wire pwm0,
    output wire pwm1,
    output wire pwm2,
    output wire pwm3
);

    // Signals to drive the top-level ASIC module
    reg        cfg_wr;
    reg [1:0]  lane_sel;
    reg [1:0]  f_sel;
    reg        mode_wr;
    reg        mode_in;
    
    wire [15:0] sensor_sel;
    wire [3:0]  pwm_out;

    // Pack the ADC feedback inputs into a 32-bit digital_data bus
    wire [31:0] digital_data;
    assign digital_data[7:0]   = {p_adc_u2_b11, p_adc_u2_b10, p_adc_u2_b9, p_adc_u2_b8, p_adc_u2_b7, p_adc_u2_b6, p_adc_u2_b5, p_adc_u2_b4};
    assign digital_data[15:8]  = {p_adc_u1_b11, p_adc_u1_b10, p_adc_u1_b9, p_adc_u1_b8, p_adc_u1_b7, p_adc_u1_b6, p_adc_u1_b5, p_adc_u1_b4};
    assign digital_data[23:16] = {t_adc_u2_b11, t_adc_u2_b10, t_adc_u2_b9, t_adc_u2_b8, t_adc_u2_b7, t_adc_u2_b6, t_adc_u2_b5, t_adc_u2_b4};
    assign digital_data[31:24] = {t_adc_u1_b11, t_adc_u1_b10, t_adc_u1_b9, t_adc_u1_b8, t_adc_u1_b7, t_adc_u1_b6, t_adc_u1_b5, t_adc_u1_b4};

    // Strobe data_valid once every 16 cycles (at div_cnt == 7, before the mux switches)
    reg [3:0] div_cnt;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            div_cnt <= 4'd0;
        end else begin
            div_cnt <= div_cnt + 4'd1;
        end
    end
    wire data_valid = (div_cnt == 4'd7);

    // Instantiate top-level ASIC
    asic u_asic (
        .clk          (clk),
        .clk_pwm      (clk_pwm),
        .rst          (rst),
        .cfg_wr       (cfg_wr),
        .lane_sel     (lane_sel),
        .f_sel        (f_sel),
        .mode_wr      (mode_wr),
        .mode_in      (mode_in),
        .data_valid   (data_valid),
        .digital_data (digital_data),
        .freeze       (1'b0),
        .sensor_sel   (sensor_sel),
        .pwm_out      (pwm_out)
    );

    // Map the 16 sensor_sel outputs and mode output
    assign sel0  = sensor_sel[0];
    assign sel1  = sensor_sel[1];
    assign sel2  = sensor_sel[2];
    assign sel3  = sensor_sel[3];
    assign sel4  = sensor_sel[4];
    assign sel5  = sensor_sel[5];
    assign sel6  = sensor_sel[6];
    assign sel7  = sensor_sel[7];
    assign sel8  = sensor_sel[8];
    assign sel9  = sensor_sel[9];
    assign sel10 = sensor_sel[10];
    assign sel11 = sensor_sel[11];
    assign sel12 = sensor_sel[12];
    assign sel13 = sensor_sel[13];
    assign sel14 = sensor_sel[14];
    assign sel15 = sensor_sel[15];

    assign pwm0 = pwm_out[0];
    assign pwm1 = pwm_out[1];
    assign pwm2 = pwm_out[2];
    assign pwm3 = pwm_out[3];
    
    // We maintain mode internally as driven by our configuration
    reg mode_reg;
    assign mode = mode_reg;
    assign mode_bar = ~mode_reg;

    // State machine for configuration and mode switching
    reg [3:0] state;
    reg [15:0] cycle_counter;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state         <= 4'd0;
            cycle_counter <= 16'd0;
            cfg_wr        <= 1'b0;
            lane_sel      <= 2'd0;
            f_sel         <= 2'd0;
            mode_wr       <= 1'b0;
            mode_in       <= 1'b0;
            mode_reg      <= 1'b0;
        end else begin
            case (state)
                4'd0: begin
                    state <= 4'd1;
                end
                
                4'd1: begin
                    cfg_wr   <= 1'b1;
                    lane_sel <= 2'd0;
                    f_sel    <= 2'd3;
                    state    <= 4'd2;
                end
                
                4'd2: begin
                    cfg_wr   <= 1'b1;
                    lane_sel <= 2'd1;
                    f_sel    <= 2'd3;
                    state    <= 4'd3;
                end
                
                4'd3: begin
                    cfg_wr   <= 1'b1;
                    lane_sel <= 2'd2;
                    f_sel    <= 2'd3;
                    state    <= 4'd4;
                end
                
                4'd4: begin
                    cfg_wr   <= 1'b1;
                    lane_sel <= 2'd3;
                    f_sel    <= 2'd3;
                    state    <= 4'd5;
                end
                
                4'd5: begin
                    cfg_wr <= 1'b0;
                    state  <= 4'd6;
                end
                
                4'd6: begin
                    mode_wr  <= 1'b1;
                    mode_in  <= 1'b0;
                    mode_reg <= 1'b0;
                    state    <= 4'd7;
                end
                
                4'd7: begin
                    mode_wr <= 1'b0;
                    state   <= 4'd8;
                    cycle_counter <= 16'd0;
                end
                
                4'd8: begin
                    // 100 us with 1.28 us clk period is ~78 cycles (wait, let's keep it at 78 cycles or 10000 clock cycles depending on speed).
                    // Since the master clk period is 1.28 us, let's toggle mode to 1 at 100 us.
                    // 100 us / 1.28 us = ~78 cycles.
                    if (cycle_counter >= 16'd78) begin
                        state <= 4'd9;
                    end else begin
                        cycle_counter <= cycle_counter + 16'd1;
                    end
                end
                
                4'd9: begin
                    mode_wr  <= 1'b1;
                    mode_in  <= 1'b1;
                    mode_reg <= 1'b1;
                    state    <= 4'd10;
                end
                
                4'd10: begin
                    mode_wr <= 1'b0;
                    state   <= 4'd11;
                end
                
                4'd11: begin
                    // Remain in Mode 1
                end
                
                default: state <= 4'd11;
            endcase
        end
    end

endmodule
