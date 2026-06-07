// Mixed-Signal RTL Integration Testbench Example
// Shows how to connect analog behavioral models with digital RTL

`timescale 1ns/1ps

module mixed_signal_integration_tb ();
    
    // ===== Clock and Reset =====
    logic clk;
    logic rst_n;
    
    // ===== ADC Signals =====
    logic adc_start;
    real  analog_signal;
    logic [7:0] adc_output;
    logic adc_conversion_done;
    
    // ===== DAC Signals =====
    logic dac_load;
    logic [7:0] dac_input;
    real  dac_output;
    
    // ===== RTL Signals =====
    logic [7:0] rtl_data_reg;
    logic rtl_processing;
    
    // ===========================
    // Instantiate ADC Behavioral Model
    // ===========================
    adc_behavioral #(
        .RESOLUTION(8),
        .REF_VOLTAGE(1.8),
        .CONVERSION_TIME(1000)
    ) adc_inst (
        .clk(clk),
        .rst_n(rst_n),
        .start_conversion(adc_start),
        .analog_input(analog_signal),
        .digital_output(adc_output),
        .conversion_done(adc_conversion_done)
    );
    
    // ===========================
    // Instantiate DAC Behavioral Model
    // ===========================
    dac_behavioral #(
        .RESOLUTION(8),
        .REF_VOLTAGE(1.8),
        .SETTLING_TIME(500)
    ) dac_inst (
        .clk(clk),
        .rst_n(rst_n),
        .load_data(dac_load),
        .digital_input(dac_input),
        .analog_output(dac_output)
    );
    
    // ===========================
    // Sample RTL Controller (Replace with your actual RTL)
    // ===========================
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            adc_start <= 1'b0;
            dac_load <= 1'b0;
            rtl_data_reg <= 8'b0;
            rtl_processing <= 1'b0;
        end
        else begin
            // Start ADC conversion at regular intervals
            if (rtl_processing == 1'b0) begin
                adc_start <= 1'b1;
                rtl_processing <= 1'b1;
            end
            else if (adc_conversion_done) begin
                adc_start <= 1'b0;
                rtl_data_reg <= adc_output;  // Capture ADC result
                
                // Process data: simple example - shift right by 1
                dac_input <= {rtl_data_reg[6:0], 1'b0};
                dac_load <= 1'b1;
                rtl_processing <= 1'b0;
            end
            else begin
                dac_load <= 1'b0;
            end
        end
    end
    
    // ===========================
    // Clock Generation (100 MHz = 10ns period)
    // ===========================
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end
    
    // ===========================
    // Reset Generation
    // ===========================
    initial begin
        rst_n = 1'b0;
        #100 rst_n = 1'b1;
    end
    
    // ===========================
    // Analog Stimulus
    // ===========================
    initial begin
        analog_signal = 0.0;
        #500;
        
        // Test 1: Ramp input from 0V to 1.8V
        for (real v = 0.0; v <= 1.8; v += 0.1) begin
            analog_signal = v;
            #5000;
        end
        
        // Test 2: Step inputs
        analog_signal = 0.5;
        #5000;
        analog_signal = 1.0;
        #5000;
        analog_signal = 1.5;
        #5000;
        analog_signal = 1.8;
        #5000;
        
        // Test 3: Out of range
        analog_signal = 2.5;  // Should clamp to 1.8V
        #5000;
        analog_signal = -0.5;  // Should clamp to 0V
        #5000;
        
        #10000 $finish;
    end
    
    // ===========================
    // Monitoring and Logging
    // ===========================
    initial begin
        $dumpfile("mixed_signal.vcd");
        $dumpvars(0, mixed_signal_integration_tb);
    end
    
    always @(posedge clk) begin
        if (adc_conversion_done) begin
            $display("@%0t ns | Analog Input: %f V | ADC Output: %d (0x%02h) | DAC Output: %f V", 
                     $time, analog_signal, adc_output, adc_output, dac_output);
        end
    end

endmodule
