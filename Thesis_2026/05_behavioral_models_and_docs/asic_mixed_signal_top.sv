`timescale 1ns/1ps

// =======================================================
// Mixed-Signal Integration Wrapper for Digital ASIC
// Pressure analog block + Temperature analog block + 4 flash ADCs
// =======================================================

module asic_mixed_signal_top (
    input  wire        clk,
    input  wire        rst,
    input  wire        cfg_wr,
    input  wire [1:0]  lane_sel,
    input  wire [1:0]  f_sel,
    input  wire        mode_wr,
    input  wire        mode_in,
    input  wire        data_valid,
    input  wire        freeze,

    // analog_in[0:7]  = pressure p1..p8
    // analog_in[8:15] = temperature t1..t8
    input  real        analog_in[15:0],

    output wire [15:0] sensor_sel,
    output wire [3:0]  pwm_out,

    // Backward-compatible aliases: pressure outputs
    output real        out_u2,
    output real        out_u1,

    // Explicit analog outputs before ADC conversion
    output real        pressure_out_u2,
    output real        pressure_out_u1,
    output real        temperature_out_u2,
    output real        temperature_out_u1,

    // ADC conversion status and data
    output logic       analog_valid,
    output logic [3:0] analog_channel,
    output logic [11:0] pressure_adc_u2_code,
    output logic [11:0] pressure_adc_u1_code,
    output logic [11:0] temperature_adc_u2_code,
    output logic [11:0] temperature_adc_u1_code,
    output wire [47:0] adc_data_full,

    // 32-bit packed value driven into the existing ASIC digital_data input.
    output wire [31:0] analog_data
);

    logic rst_n;
    assign rst_n = ~rst;

    // Mirror the ASIC controller's mode register so the analog models use the
    // same latched mode that produces sensor_sel.
    logic mode_reg;
    always_ff @(posedge clk or posedge rst) begin
        if (rst)
            mode_reg <= 1'b0;
        else if (mode_wr)
            mode_reg <= mode_in;
    end

    function automatic logic [3:0] decode_sensor_channel(input logic [15:0] sel);
        logic [3:0] first_active;
        begin
            first_active = 4'd0;
            for (int i = 0; i < 16; i = i + 1) begin
                if (sel[i]) begin
                    first_active = i;
                    break;
                end
            end
            return first_active;
        end
    endfunction

    assign analog_channel = decode_sensor_channel(sensor_sel);

    // Split the 16-sensor ASIC selection into two 8-channel analog front-ends.
    // The LTspice front-end topology is 8-channel, so we reuse it once for
    // pressure and once for temperature.
    real pressure_in[15:0];
    real temperature_in[15:0];
    logic [15:0] pressure_sensor_sel;
    logic [15:0] temperature_sensor_sel;

    always_comb begin
        pressure_sensor_sel = 16'd0;
        temperature_sensor_sel = 16'd0;

        for (int i = 0; i < 16; i = i + 1) begin
            pressure_in[i] = 0.0;
            temperature_in[i] = 0.0;
        end

        for (int i = 0; i < 8; i = i + 1) begin
            pressure_in[i] = analog_in[i];
            temperature_in[i] = analog_in[i + 8];
            pressure_sensor_sel[i] = sensor_sel[i];
            temperature_sensor_sel[i] = sensor_sel[i + 8];
        end
    end

    logic pressure_valid;
    logic temperature_valid;

    assign analog_valid = pressure_valid & temperature_valid;

    // Backward-compatible aliases used by older testbenches.
    always_comb begin
        out_u2 = pressure_out_u2;
        out_u1 = pressure_out_u1;
    end

    // Pressure block: gain selected to match the fixed pressure LTspice circuit.
    asic_analog_behavioral_v2 #(
        .NUM_CHANNELS(16),
        .VDD(5.0),
        .GAIN_U1(2.0),
        .GAIN_U2(2.0),
        .CONVERSION_DELAY_NS(100)
    ) u_pressure_block (
        .clk        (clk),
        .rst_n      (rst_n),
        .analog_in  (pressure_in),
        .sensor_sel (pressure_sensor_sel),
        .mode       (mode_reg),
        .out_u2     (pressure_out_u2),
        .out_u1     (pressure_out_u1),
        .valid      (pressure_valid)
    );

    // Temperature block: higher gain selected to bring the temperature waveform
    // into a useful ADC range, matching the separate temperature LTspice circuit.
    asic_analog_behavioral_v2 #(
        .NUM_CHANNELS(16),
        .VDD(5.0),
        .GAIN_U1(10.0),
        .GAIN_U2(10.0),
        .CONVERSION_DELAY_NS(100)
    ) u_temperature_block (
        .clk        (clk),
        .rst_n      (rst_n),
        .analog_in  (temperature_in),
        .sensor_sel (temperature_sensor_sel),
        .mode       (mode_reg),
        .out_u2     (temperature_out_u2),
        .out_u1     (temperature_out_u1),
        .valid      (temperature_valid)
    );

    logic [31:0] analog_data_reg;
    logic        data_valid_internal;
    logic        flash_start;
    logic        flash_busy;
    logic        all_flash_done;

    logic pressure_done_u2;
    logic pressure_done_u1;
    logic temperature_done_u2;
    logic temperature_done_u1;

    assign all_flash_done = pressure_done_u2 & pressure_done_u1 &
                            temperature_done_u2 & temperature_done_u1;

    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            flash_start <= 1'b0;
            flash_busy <= 1'b0;
            analog_data_reg <= 32'd0;
        end else begin
            if (!flash_busy && analog_valid) begin
                flash_start <= 1'b1;
                flash_busy <= 1'b1;
            end else begin
                flash_start <= 1'b0;
            end

            if (all_flash_done) begin
                // Existing ASIC digital_data is 32 bits, so keep the upper
                // 8 bits of each 12-bit flash ADC result.
                // [7:0]   pressure U2 / N002 / p1..p4 bank
                // [15:8]  pressure U1 / N022 / p5..p8 bank
                // [23:16] temperature U2 / N002 / t1..t4 bank
                // [31:24] temperature U1 / N022 / t5..t8 bank
                analog_data_reg <= {
                    temperature_adc_u1_code[11:4],
                    temperature_adc_u2_code[11:4],
                    pressure_adc_u1_code[11:4],
                    pressure_adc_u2_code[11:4]
                };
                flash_busy <= 1'b0;
            end
        end
    end

    assign analog_data = analog_data_reg;
    assign adc_data_full = {
        pressure_adc_u2_code,
        pressure_adc_u1_code,
        temperature_adc_u2_code,
        temperature_adc_u1_code
    };
    assign data_valid_internal = data_valid | all_flash_done;

    flash_adc_behavioral #(
        .RESOLUTION(12),
        .REF_VOLTAGE(5.0),
        .CONVERSION_CYCLES(2)
    ) u_flash_adc_pressure_u2 (
        .clk              (clk),
        .rst_n            (rst_n),
        .start_conversion (flash_start),
        .analog_input     (pressure_out_u2),
        .digital_output   (pressure_adc_u2_code),
        .conversion_done  (pressure_done_u2)
    );

    flash_adc_behavioral #(
        .RESOLUTION(12),
        .REF_VOLTAGE(5.0),
        .CONVERSION_CYCLES(2)
    ) u_flash_adc_pressure_u1 (
        .clk              (clk),
        .rst_n            (rst_n),
        .start_conversion (flash_start),
        .analog_input     (pressure_out_u1),
        .digital_output   (pressure_adc_u1_code),
        .conversion_done  (pressure_done_u1)
    );

    flash_adc_behavioral #(
        .RESOLUTION(12),
        .REF_VOLTAGE(5.0),
        .CONVERSION_CYCLES(2)
    ) u_flash_adc_temperature_u2 (
        .clk              (clk),
        .rst_n            (rst_n),
        .start_conversion (flash_start),
        .analog_input     (temperature_out_u2),
        .digital_output   (temperature_adc_u2_code),
        .conversion_done  (temperature_done_u2)
    );

    flash_adc_behavioral #(
        .RESOLUTION(12),
        .REF_VOLTAGE(5.0),
        .CONVERSION_CYCLES(2)
    ) u_flash_adc_temperature_u1 (
        .clk              (clk),
        .rst_n            (rst_n),
        .start_conversion (flash_start),
        .analog_input     (temperature_out_u1),
        .digital_output   (temperature_adc_u1_code),
        .conversion_done  (temperature_done_u1)
    );

    asic u_asic (
        .clk          (clk),
        .rst          (rst),
        .cfg_wr       (cfg_wr),
        .lane_sel     (lane_sel),
        .f_sel        (f_sel),
        .mode_wr      (mode_wr),
        .mode_in      (mode_in),
        .data_valid   (data_valid_internal),
        .digital_data (analog_data_reg),
        .freeze       (freeze),
        .sensor_sel   (sensor_sel),
        .pwm_out      (pwm_out)
    );

endmodule
