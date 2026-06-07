// Flash ADC Behavioral Model
// This is a simulation model for a flash ADC used to digitize analog outputs.

`timescale 1ns/1ps

module flash_adc_behavioral #(
    parameter int RESOLUTION = 12,           // Flash ADC resolution in bits
    parameter real REF_VOLTAGE = 5.0,        // Reference voltage
    parameter int CONVERSION_CYCLES = 2      // Conversion delay in clock cycles
) (
    input  logic                   clk,
    input  logic                   rst_n,
    input  logic                   start_conversion,
    input  real                    analog_input,
    output logic [RESOLUTION-1:0]  digital_output,
    output logic                   conversion_done
);

    localparam int MAX_CODE = (1 << RESOLUTION) - 1;
    real LSB_SIZE;
    real code_real;
    int code_int;
    int conversion_countdown;
    logic conversion_in_progress;

    initial LSB_SIZE = REF_VOLTAGE / real'(1 << RESOLUTION);

    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            digital_output <= '0;
            conversion_done <= 1'b0;
            conversion_in_progress <= 1'b0;
            conversion_countdown <= 0;
        end else begin
            if (conversion_in_progress) begin
                if (conversion_countdown > 0) begin
                    conversion_countdown <= conversion_countdown - 1;
                    conversion_done <= 1'b0;
                end else begin
                    conversion_in_progress <= 1'b0;
                    if (analog_input <= 0.0)
                        digital_output <= '0;
                    else if (analog_input >= REF_VOLTAGE)
                        digital_output <= MAX_CODE;
                    else begin
                        code_real = (analog_input / LSB_SIZE) + 0.5;
                        code_int = $rtoi(code_real);
                        if (code_int > MAX_CODE)
                            code_int = MAX_CODE;
                        digital_output <= code_int;
                    end
                    conversion_done <= 1'b1;
                end
            end else begin
                conversion_done <= 1'b0;
                if (start_conversion) begin
                    conversion_in_progress <= 1'b1;
                    conversion_countdown <= CONVERSION_CYCLES - 1;
                end
            end
        end
    end

endmodule
