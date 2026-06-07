// ADC Behavioral Model - Suitable for RTL Integration
// Use this module to simulate ADC behavior in mixed-signal testbenches

`timescale 1ns/1ps

module adc_behavioral #(
    parameter RESOLUTION = 8,           // ADC resolution in bits
    parameter real REF_VOLTAGE = 1.8,   // Reference voltage
    parameter CONVERSION_TIME = 1000    // Conversion time in ns
) (
    input  logic clk,                   // ADC clock
    input  logic rst_n,                 // Active low reset
    input  logic start_conversion,      // Start conversion pulse
    input  real  analog_input,          // Analog input voltage (real)
    output logic [RESOLUTION-1:0] digital_output,  // Digital output
    output logic conversion_done        // Conversion complete flag
);

    localparam integer MAX_CODE = (1 << RESOLUTION) - 1;
    
    logic [RESOLUTION-1:0] digital_value;
    real quantized_value;
    real LSB_size;
    
    // Calculate LSB size
    initial LSB_size = REF_VOLTAGE / real'(1 << RESOLUTION);
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            digital_output <= '0;
            conversion_done <= 1'b0;
            digital_value <= '0;
        end
        else begin
            conversion_done <= 1'b0;  // Default
            
            if (start_conversion) begin
                // Add conversion delay
                #(CONVERSION_TIME);
                
                // Clamp input to valid range [0, REF_VOLTAGE]
                if (analog_input >= REF_VOLTAGE) begin
                    quantized_value = REF_VOLTAGE;
                end
                else if (analog_input <= 0) begin
                    quantized_value = 0;
                end
                else begin
                    quantized_value = analog_input;
                end
                
                // Quantize: convert analog voltage to digital code
                // Formula: digital_code = round(analog_input / LSB_size)
                digital_value = $rtoi((quantized_value / LSB_size) + 0.5);
                
                // Ensure output stays within valid range
                if (digital_value > MAX_CODE)
                    digital_value = MAX_CODE;
                
                digital_output <= digital_value;
                conversion_done <= 1'b1;
            end
        end
    end

endmodule
