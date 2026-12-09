`timescale 1ns/1ps

module afe_adc_behavioral_model #(
    parameter integer VDD_DIGITAL_MV = 1800,
    parameter integer VDDA_MV = 3300,
    parameter integer VSSA_MV = 0,
    parameter integer PRESSURE_GAIN_NUM = 2,
    parameter integer PRESSURE_GAIN_DEN = 1,
    parameter integer TEMP_GAIN_NUM = 15,
    parameter integer TEMP_GAIN_DEN = 2
) (
    input  logic        clk,
    input  logic        rst,
    input  logic        mode,
    input  logic [15:0] sensor_sel,
    input  logic        sample_strobe,
    input  logic [95:0] pressure_sensor_mv,
    input  logic [95:0] temperature_sensor_mv,
    output logic        data_valid,
    output logic [31:0] digital_data
);
    localparam integer ADC_MAX_CODE = 4095;
    localparam integer ADC_SCALE = 4096;
    localparam integer ADC_OUTPUT_SHIFT = 4;

    logic [7:0] pressure_u2;
    logic [7:0] pressure_u1;
    logic [7:0] temperature_u2;
    logic [7:0] temperature_u1;

    function automatic [7:0] adc_code_for_selection(
        input logic [7:0] selection,
        input logic [95:0] sensor_values_mv,
        input integer sensor_offset,
        input integer gain_num,
        input integer gain_den
    );
        integer i;
        integer selected_count;
        integer selected_voltage_sum;
        integer input_mv;
        integer output_mv;
        integer reference_mv;
        integer adc_code;
        begin
            selected_count = 0;
            selected_voltage_sum = 0;
            for (i = 0; i < 8; i = i + 1) begin
                if (selection[i]) begin
                    selected_count = selected_count + 1;
                    selected_voltage_sum =
                        selected_voltage_sum +
                        sensor_values_mv[(sensor_offset + i) * 12 +: 12];
                end
            end

            reference_mv = VDDA_MV - VSSA_MV;
            adc_code = 0;
            if ((selected_count > 0) && (reference_mv > 0) && (gain_den > 0)) begin
                input_mv = selected_voltage_sum / selected_count;
                output_mv = ((input_mv * gain_num) + (gain_den / 2)) / gain_den;
                if (output_mv > reference_mv)
                    output_mv = reference_mv;
                adc_code = ((output_mv * ADC_SCALE) + (reference_mv / 2)) / reference_mv;
                if (adc_code > ADC_MAX_CODE)
                    adc_code = ADC_MAX_CODE;
            end
            adc_code_for_selection = adc_code >> ADC_OUTPUT_SHIFT;
        end
    endfunction

    always_comb begin
        pressure_u2 = 8'd0;
        pressure_u1 = 8'd0;
        temperature_u2 = 8'd0;
        temperature_u1 = 8'd0;

        if (mode == 1'b0) begin
            pressure_u2 = adc_code_for_selection(
                {4'b0, sensor_sel[3:0]}, pressure_sensor_mv, 0, PRESSURE_GAIN_NUM, PRESSURE_GAIN_DEN
            );
            pressure_u1 = adc_code_for_selection(
                {4'b0, sensor_sel[7:4]}, pressure_sensor_mv, 4, PRESSURE_GAIN_NUM, PRESSURE_GAIN_DEN
            );
            temperature_u2 = adc_code_for_selection(
                {4'b0, sensor_sel[11:8]}, temperature_sensor_mv, 0, TEMP_GAIN_NUM, TEMP_GAIN_DEN
            );
            temperature_u1 = adc_code_for_selection(
                {4'b0, sensor_sel[15:12]}, temperature_sensor_mv, 4, TEMP_GAIN_NUM, TEMP_GAIN_DEN
            );
        end else begin
            pressure_u2 = adc_code_for_selection(
                sensor_sel[7:0], pressure_sensor_mv, 0, PRESSURE_GAIN_NUM, PRESSURE_GAIN_DEN
            );
            temperature_u2 = adc_code_for_selection(
                sensor_sel[15:8], temperature_sensor_mv, 0, TEMP_GAIN_NUM, TEMP_GAIN_DEN
            );
        end
    end

    initial begin
        if ((VDD_DIGITAL_MV <= 0) || (VDDA_MV <= VSSA_MV))
            $fatal(1, "Behavioral AFE requires valid, separately powered digital and analog rails");
    end

    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            data_valid  <= 1'b0;
            digital_data <= 32'd0;
        end else begin
            data_valid <= sample_strobe;
            if (sample_strobe)
                digital_data <= {temperature_u1, temperature_u2, pressure_u1, pressure_u2};
        end
    end
endmodule
