`timescale 1ns/1ps

// Simplified co-simulation wrapper for 256-sensor ASIC
// Only mode[1:0] and pwm[15:0] are exposed as cosim outputs.
// The sensor_sel signals are handled internally by the digital logic
// but not routed to ngspice (too many pins causes ngspice XSPICE crash).
// The analog scan pattern is generated behaviorally in SPICE instead.

module asic_256_cosim_wrapper (
    input  wire clk,
    input  wire clk_pwm,
    input  wire rst,

    // ADC feedback inputs: 8 pressure ADCs x 8 bits + 8 temperature ADCs x 8 bits
    input  wire p_adc_b4_0,  input  wire p_adc_b5_0,  input  wire p_adc_b6_0,  input  wire p_adc_b7_0,
    input  wire p_adc_b8_0,  input  wire p_adc_b9_0,  input  wire p_adc_b10_0, input  wire p_adc_b11_0,
    input  wire p_adc_b4_1,  input  wire p_adc_b5_1,  input  wire p_adc_b6_1,  input  wire p_adc_b7_1,
    input  wire p_adc_b8_1,  input  wire p_adc_b9_1,  input  wire p_adc_b10_1, input  wire p_adc_b11_1,
    input  wire p_adc_b4_2,  input  wire p_adc_b5_2,  input  wire p_adc_b6_2,  input  wire p_adc_b7_2,
    input  wire p_adc_b8_2,  input  wire p_adc_b9_2,  input  wire p_adc_b10_2, input  wire p_adc_b11_2,
    input  wire p_adc_b4_3,  input  wire p_adc_b5_3,  input  wire p_adc_b6_3,  input  wire p_adc_b7_3,
    input  wire p_adc_b8_3,  input  wire p_adc_b9_3,  input  wire p_adc_b10_3, input  wire p_adc_b11_3,
    input  wire p_adc_b4_4,  input  wire p_adc_b5_4,  input  wire p_adc_b6_4,  input  wire p_adc_b7_4,
    input  wire p_adc_b8_4,  input  wire p_adc_b9_4,  input  wire p_adc_b10_4, input  wire p_adc_b11_4,
    input  wire p_adc_b4_5,  input  wire p_adc_b5_5,  input  wire p_adc_b6_5,  input  wire p_adc_b7_5,
    input  wire p_adc_b8_5,  input  wire p_adc_b9_5,  input  wire p_adc_b10_5, input  wire p_adc_b11_5,
    input  wire p_adc_b4_6,  input  wire p_adc_b5_6,  input  wire p_adc_b6_6,  input  wire p_adc_b7_6,
    input  wire p_adc_b8_6,  input  wire p_adc_b9_6,  input  wire p_adc_b10_6, input  wire p_adc_b11_6,
    input  wire p_adc_b4_7,  input  wire p_adc_b5_7,  input  wire p_adc_b6_7,  input  wire p_adc_b7_7,
    input  wire p_adc_b8_7,  input  wire p_adc_b9_7,  input  wire p_adc_b10_7, input  wire p_adc_b11_7,

    input  wire t_adc_b4_0,  input  wire t_adc_b5_0,  input  wire t_adc_b6_0,  input  wire t_adc_b7_0,
    input  wire t_adc_b8_0,  input  wire t_adc_b9_0,  input  wire t_adc_b10_0, input  wire t_adc_b11_0,
    input  wire t_adc_b4_1,  input  wire t_adc_b5_1,  input  wire t_adc_b6_1,  input  wire t_adc_b7_1,
    input  wire t_adc_b8_1,  input  wire t_adc_b9_1,  input  wire t_adc_b10_1, input  wire t_adc_b11_1,
    input  wire t_adc_b4_2,  input  wire t_adc_b5_2,  input  wire t_adc_b6_2,  input  wire t_adc_b7_2,
    input  wire t_adc_b8_2,  input  wire t_adc_b9_2,  input  wire t_adc_b10_2, input  wire t_adc_b11_2,
    input  wire t_adc_b4_3,  input  wire t_adc_b5_3,  input  wire t_adc_b6_3,  input  wire t_adc_b7_3,
    input  wire t_adc_b8_3,  input  wire t_adc_b9_3,  input  wire t_adc_b10_3, input  wire t_adc_b11_3,
    input  wire t_adc_b4_4,  input  wire t_adc_b5_4,  input  wire t_adc_b6_4,  input  wire t_adc_b7_4,
    input  wire t_adc_b8_4,  input  wire t_adc_b9_4,  input  wire t_adc_b10_4, input  wire t_adc_b11_4,
    input  wire t_adc_b4_5,  input  wire t_adc_b5_5,  input  wire t_adc_b6_5,  input  wire t_adc_b7_5,
    input  wire t_adc_b8_5,  input  wire t_adc_b9_5,  input  wire t_adc_b10_5, input  wire t_adc_b11_5,
    input  wire t_adc_b4_6,  input  wire t_adc_b5_6,  input  wire t_adc_b6_6,  input  wire t_adc_b7_6,
    input  wire t_adc_b8_6,  input  wire t_adc_b9_6,  input  wire t_adc_b10_6, input  wire t_adc_b11_6,
    input  wire t_adc_b4_7,  input  wire t_adc_b5_7,  input  wire t_adc_b6_7,  input  wire t_adc_b7_7,
    input  wire t_adc_b8_7,  input  wire t_adc_b9_7,  input  wire t_adc_b10_7, input  wire t_adc_b11_7,

    // Mode outputs (2-bit: decoded to 2 separate wires)
    output wire mode0,
    output wire mode1,

    // PWM outputs (16 channels)
    output wire pwm0,
    output wire pwm1,
    output wire pwm2,
    output wire pwm3,
    output wire pwm4,
    output wire pwm5,
    output wire pwm6,
    output wire pwm7,
    output wire pwm8,
    output wire pwm9,
    output wire pwm10,
    output wire pwm11,
    output wire pwm12,
    output wire pwm13,
    output wire pwm14,
    output wire pwm15
);

    reg        cfg_wr;
    reg [3:0]  lane_sel;
    reg [3:0]  f_sel;
    reg        mode_wr;
    reg [1:0]  mode_in;
    reg [1:0]  mode_reg;

    wire [255:0] sensor_sel;  // internal, not exported
    wire [15:0]  pwm_out;

    // Pack ADC feedback into 128-bit digital_data bus
    wire [127:0] digital_data;
    assign digital_data[7:0]   = {p_adc_b11_0, p_adc_b10_0, p_adc_b9_0, p_adc_b8_0, p_adc_b7_0, p_adc_b6_0, p_adc_b5_0, p_adc_b4_0};
    assign digital_data[15:8]  = {p_adc_b11_1, p_adc_b10_1, p_adc_b9_1, p_adc_b8_1, p_adc_b7_1, p_adc_b6_1, p_adc_b5_1, p_adc_b4_1};
    assign digital_data[23:16] = {p_adc_b11_2, p_adc_b10_2, p_adc_b9_2, p_adc_b8_2, p_adc_b7_2, p_adc_b6_2, p_adc_b5_2, p_adc_b4_2};
    assign digital_data[31:24] = {p_adc_b11_3, p_adc_b10_3, p_adc_b9_3, p_adc_b8_3, p_adc_b7_3, p_adc_b6_3, p_adc_b5_3, p_adc_b4_3};
    assign digital_data[39:32] = {p_adc_b11_4, p_adc_b10_4, p_adc_b9_4, p_adc_b8_4, p_adc_b7_4, p_adc_b6_4, p_adc_b5_4, p_adc_b4_4};
    assign digital_data[47:40] = {p_adc_b11_5, p_adc_b10_5, p_adc_b9_5, p_adc_b8_5, p_adc_b7_5, p_adc_b6_5, p_adc_b5_5, p_adc_b4_5};
    assign digital_data[55:48] = {p_adc_b11_6, p_adc_b10_6, p_adc_b9_6, p_adc_b8_6, p_adc_b7_6, p_adc_b6_6, p_adc_b5_6, p_adc_b4_6};
    assign digital_data[63:56] = {p_adc_b11_7, p_adc_b10_7, p_adc_b9_7, p_adc_b8_7, p_adc_b7_7, p_adc_b6_7, p_adc_b5_7, p_adc_b4_7};

    assign digital_data[71:64]  = {t_adc_b11_0, t_adc_b10_0, t_adc_b9_0, t_adc_b8_0, t_adc_b7_0, t_adc_b6_0, t_adc_b5_0, t_adc_b4_0};
    assign digital_data[79:72]  = {t_adc_b11_1, t_adc_b10_1, t_adc_b9_1, t_adc_b8_1, t_adc_b7_1, t_adc_b6_1, t_adc_b5_1, t_adc_b4_1};
    assign digital_data[87:80]  = {t_adc_b11_2, t_adc_b10_2, t_adc_b9_2, t_adc_b8_2, t_adc_b7_2, t_adc_b6_2, t_adc_b5_2, t_adc_b4_2};
    assign digital_data[95:88]  = {t_adc_b11_3, t_adc_b10_3, t_adc_b9_3, t_adc_b8_3, t_adc_b7_3, t_adc_b6_3, t_adc_b5_3, t_adc_b4_3};
    assign digital_data[103:96] = {t_adc_b11_4, t_adc_b10_4, t_adc_b9_4, t_adc_b8_4, t_adc_b7_4, t_adc_b6_4, t_adc_b5_4, t_adc_b4_4};
    assign digital_data[111:104]= {t_adc_b11_5, t_adc_b10_5, t_adc_b9_5, t_adc_b8_5, t_adc_b7_5, t_adc_b6_5, t_adc_b5_5, t_adc_b4_5};
    assign digital_data[119:112]= {t_adc_b11_6, t_adc_b10_6, t_adc_b9_6, t_adc_b8_6, t_adc_b7_6, t_adc_b6_6, t_adc_b5_6, t_adc_b4_6};
    assign digital_data[127:120]= {t_adc_b11_7, t_adc_b10_7, t_adc_b9_7, t_adc_b8_7, t_adc_b7_7, t_adc_b6_7, t_adc_b5_7, t_adc_b4_7};

    // data_valid strobe: once every 16 cycles
    reg [3:0] div_cnt;
    always @(posedge clk or posedge rst) begin
        if (rst) div_cnt <= 4'd0;
        else     div_cnt <= div_cnt + 4'd1;
    end
    wire data_valid = (div_cnt == 4'd7);

    // Instantiate the ASIC
    asic_256 u_asic (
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

    // Expose mode and pwm outputs
    assign mode0 = mode_reg[0];
    assign mode1 = mode_reg[1];

    assign pwm0  = pwm_out[0];
    assign pwm1  = pwm_out[1];
    assign pwm2  = pwm_out[2];
    assign pwm3  = pwm_out[3];
    assign pwm4  = pwm_out[4];
    assign pwm5  = pwm_out[5];
    assign pwm6  = pwm_out[6];
    assign pwm7  = pwm_out[7];
    assign pwm8  = pwm_out[8];
    assign pwm9  = pwm_out[9];
    assign pwm10 = pwm_out[10];
    assign pwm11 = pwm_out[11];
    assign pwm12 = pwm_out[12];
    assign pwm13 = pwm_out[13];
    assign pwm14 = pwm_out[14];
    assign pwm15 = pwm_out[15];

    // State machine: configure 16 lanes then cycle Mode 0->1->2->3
    reg [7:0]  state;
    reg [15:0] cycle_counter;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state         <= 8'd0;
            cycle_counter <= 16'd0;
            cfg_wr        <= 1'b0;
            lane_sel      <= 4'd0;
            f_sel         <= 4'd0;
            mode_wr       <= 1'b0;
            mode_in       <= 2'b00;
            mode_reg      <= 2'b00;
        end else begin
            case (state)
                8'd0:  state <= 8'd1;
                8'd1:  begin cfg_wr <= 1'b1; lane_sel <= 4'd0;  f_sel <= 4'd3; state <= 8'd2;  end
                8'd2:  begin cfg_wr <= 1'b1; lane_sel <= 4'd1;  f_sel <= 4'd3; state <= 8'd3;  end
                8'd3:  begin cfg_wr <= 1'b1; lane_sel <= 4'd2;  f_sel <= 4'd3; state <= 8'd4;  end
                8'd4:  begin cfg_wr <= 1'b1; lane_sel <= 4'd3;  f_sel <= 4'd3; state <= 8'd5;  end
                8'd5:  begin cfg_wr <= 1'b1; lane_sel <= 4'd4;  f_sel <= 4'd3; state <= 8'd6;  end
                8'd6:  begin cfg_wr <= 1'b1; lane_sel <= 4'd5;  f_sel <= 4'd3; state <= 8'd7;  end
                8'd7:  begin cfg_wr <= 1'b1; lane_sel <= 4'd6;  f_sel <= 4'd3; state <= 8'd8;  end
                8'd8:  begin cfg_wr <= 1'b1; lane_sel <= 4'd7;  f_sel <= 4'd3; state <= 8'd9;  end
                8'd9:  begin cfg_wr <= 1'b1; lane_sel <= 4'd8;  f_sel <= 4'd3; state <= 8'd10; end
                8'd10: begin cfg_wr <= 1'b1; lane_sel <= 4'd9;  f_sel <= 4'd3; state <= 8'd11; end
                8'd11: begin cfg_wr <= 1'b1; lane_sel <= 4'd10; f_sel <= 4'd3; state <= 8'd12; end
                8'd12: begin cfg_wr <= 1'b1; lane_sel <= 4'd11; f_sel <= 4'd3; state <= 8'd13; end
                8'd13: begin cfg_wr <= 1'b1; lane_sel <= 4'd12; f_sel <= 4'd3; state <= 8'd14; end
                8'd14: begin cfg_wr <= 1'b1; lane_sel <= 4'd13; f_sel <= 4'd3; state <= 8'd15; end
                8'd15: begin cfg_wr <= 1'b1; lane_sel <= 4'd14; f_sel <= 4'd3; state <= 8'd16; end
                8'd16: begin cfg_wr <= 1'b1; lane_sel <= 4'd15; f_sel <= 4'd3; state <= 8'd17; end
                8'd17: begin cfg_wr <= 1'b0; state <= 8'd18; end
                // Mode 0
                8'd18: begin mode_wr <= 1'b1; mode_in <= 2'b00; mode_reg <= 2'b00; state <= 8'd19; end
                8'd19: begin mode_wr <= 1'b0; state <= 8'd20; cycle_counter <= 16'd0; end
                8'd20: begin
                    if (cycle_counter >= 16'd78) state <= 8'd21;
                    else cycle_counter <= cycle_counter + 16'd1;
                end
                // Mode 1
                8'd21: begin mode_wr <= 1'b1; mode_in <= 2'b01; mode_reg <= 2'b01; state <= 8'd22; end
                8'd22: begin mode_wr <= 1'b0; state <= 8'd23; cycle_counter <= 16'd0; end
                8'd23: begin
                    if (cycle_counter >= 16'd78) state <= 8'd24;
                    else cycle_counter <= cycle_counter + 16'd1;
                end
                // Mode 2
                8'd24: begin mode_wr <= 1'b1; mode_in <= 2'b10; mode_reg <= 2'b10; state <= 8'd25; end
                8'd25: begin mode_wr <= 1'b0; state <= 8'd26; cycle_counter <= 16'd0; end
                8'd26: begin
                    if (cycle_counter >= 16'd78) state <= 8'd27;
                    else cycle_counter <= cycle_counter + 16'd1;
                end
                // Mode 3 (hold)
                8'd27: begin mode_wr <= 1'b1; mode_in <= 2'b11; mode_reg <= 2'b11; state <= 8'd28; end
                8'd28: begin mode_wr <= 1'b0; state <= 8'd29; end
                8'd29: begin /* stay in Mode 3 */ end
                default: state <= 8'd29;
            endcase
        end
    end

endmodule
