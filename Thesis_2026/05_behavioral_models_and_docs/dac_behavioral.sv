// DAC Behavioral Model - Suitable for RTL Integration
// Use this module to simulate DAC behavior in mixed-signal testbenches

`timescale 1ns/1ps

module dac_behavioral #(
    parameter RESOLUTION = 8,           // DAC resolution in bits
    parameter real REF_VOLTAGE = 1.8,   // Reference voltage
    parameter SETTLING_TIME = 500       // Settling time in ns
) (
    input  logic clk,                   // DAC clock
    input  logic rst_n,                 // Active low reset
    input  logic load_data,             // Load data pulse
    input  logic [RESOLUTION-1:0] digital_input,  // Digital input
    output real  analog_output          // Analog output voltage
);

    real analog_temp;
    real LSB_size;
    
    // Calculate LSB size
    initial LSB_size = REF_VOLTAGE / real'(1 << RESOLUTION);
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            analog_temp = 0.0;
        end
        else if (load_data) begin
            // Convert digital code to analog voltage
            // Formula: analog_output = digital_input * LSB_size
            analog_temp = real'(digital_input) * LSB_size;
            
            // Simulate settling time (in real simulation, add delay)
            #(SETTLING_TIME);
        end
    end
    
    // Continuous assignment of analog output
    assign analog_output = analog_temp;

endmodule
