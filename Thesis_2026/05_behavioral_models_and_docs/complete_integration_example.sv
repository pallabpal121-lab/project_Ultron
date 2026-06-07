// Complete Integration Example: Feedback Control System with ADC, DAC, and RTL

module ldo_behavioral #(
    parameter real V_OUT_NOM = 1.8,         // Nominal output voltage
    parameter real V_OUT_MIN = 1.76,        // Min output voltage (load regulation)
    parameter real V_OUT_MAX = 1.84,        // Max output voltage (load regulation)
    parameter real DROPOUT_VOLTAGE = 0.2,   // Min V_in - V_out
    parameter real LOAD_REGULATION = 0.05,  // mV/mA (output impedance)
    parameter real SETTLING_TIME = 5000,    // ns
    parameter real QUIESCENT_CURRENT = 1.0  // mA
) (
    input  logic clk,
    input  logic rst_n,
    input  logic enable,
    input  real  v_in,           // Input voltage
    output real  v_out,          // Output voltage
    output logic power_good,     // Power good flag
    output logic thermal_shutdown // Over-temp flag
);

    real v_out_temp;
    real output_current;
    real output_voltage;
    real load_effect;
    real line_regulation_effect;
    real temperature;
    logic settling_complete;

    // Initialize
    initial begin
        output_voltage = V_OUT_NOM;
        temperature = 25.0;  // Room temperature
        settling_complete = 1'b0;
    end

    // Simulate load regulation
    real simulated_load = 10.0;  // Default 10mA load
    always @(*) begin
        simulated_load = $random() % 100;  // Random load 0-100mA
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            v_out_temp <= V_OUT_NOM;
            power_good <= 1'b0;
            thermal_shutdown <= 1'b0;
            settling_complete <= 1'b0;
        end
        else if (enable) begin
            // Check input voltage sufficient for regulation
            if ((v_in - V_OUT_NOM) < DROPOUT_VOLTAGE) begin
                // Dropout condition
                v_out_temp = v_in - DROPOUT_VOLTAGE;
                power_good <= 1'b0;
            end
            else begin
                // Normal regulation
                // Load regulation effect
                load_effect = simulated_load * LOAD_REGULATION / 1000.0;

                // Line regulation effect (simplified)
                line_regulation_effect = (v_in - V_OUT_NOM) * 0.001;  // 0.1% line regulation

                // Calculate output voltage
                v_out_temp = V_OUT_NOM - load_effect - line_regulation_effect;

                // Clamp to regulation range
                if (v_out_temp > V_OUT_MAX)
                    v_out_temp = V_OUT_MAX;
                else if (v_out_temp < V_OUT_MIN)
                    v_out_temp = V_OUT_MIN;

                // Power good after settling
                if (!settling_complete) begin
                    #(SETTLING_TIME);
                    settling_complete <= 1'b1;
                    power_good <= 1'b1;
                end
            end

            // Simulate temperature effects
            temperature = 25.0 + (simulated_load / 10.0);  // Simplified

            // Thermal shutdown check
            if (temperature > 150.0) begin
                thermal_shutdown <= 1'b1;
                power_good <= 1'b0;
            end
            else begin
                thermal_shutdown <= 1'b0;
            end
        end
        else begin
            v_out_temp <= 0.0;
            power_good <= 1'b0;
            settling_complete <= 1'b0;
        end
    end

    assign v_out = v_out_temp;

endmodule
// This example shows a closed-loop controller integrating analog blocks with RTL logic

`timescale 1ns/1ps

// =====================================================
// Plant (Simulated System to Control)
// =====================================================
module plant #(
    parameter real TIME_CONSTANT = 10000  // µs
) (
    input  real  control_voltage,
    output real  output_voltage
);

    real output_temp;
    real input_stored;
    
    initial output_temp = 0.0;
    
    always @(*) begin
        input_stored = control_voltage;
        // First-order response: dV/dt = (u - v) / τ
        // Simplified: exponential tracking
        output_temp = output_temp + (input_stored - output_temp) * 0.1;
    end
    
    assign output_voltage = output_temp;

endmodule


// =====================================================
// Main Testbench with RTL Controller
// =====================================================
module feedback_control_system_tb ();
    
    // Clocks and resets
    logic sys_clk;
    logic rst_n;
    
    // ADC signals
    logic adc_start;
    real  plant_output;
    logic [7:0] adc_data;
    logic adc_valid;
    
    // DAC signals
    logic dac_load;
    logic [7:0] dac_data;
    real  dac_output;
    
    // Control signals
    logic [7:0] setpoint;
    logic [7:0] error;
    
    // Performance monitoring
    real  plant_input;
    
    // ===========================
    // Instantiate ADC
    // ===========================
    adc_behavioral #(
        .RESOLUTION(8),
        .REF_VOLTAGE(2.0),
        .CONVERSION_TIME(500)
    ) adc_inst (
        .clk(sys_clk),
        .rst_n(rst_n),
        .start_conversion(adc_start),
        .analog_input(plant_output),
        .digital_output(adc_data),
        .conversion_done(adc_valid)
    );
    
    // ===========================
    // Instantiate DAC
    // ===========================
    dac_behavioral #(
        .RESOLUTION(8),
        .REF_VOLTAGE(2.0),
        .SETTLING_TIME(200)
    ) dac_inst (
        .clk(sys_clk),
        .rst_n(rst_n),
        .load_data(dac_load),
        .digital_input(dac_data),
        .analog_output(dac_output)
    );
    
    // ===========================
    // Instantiate Plant (System to Control)
    // ===========================
    plant #(
        .TIME_CONSTANT(10000)
    ) plant_inst (
        .control_voltage(dac_output),
        .output_voltage(plant_output)
    );
    
    // ===========================
    // RTL Digital Controller (PID-like)
    // ===========================
    logic [7:0] proportional_out;
    logic [7:0] integral_accum;
    logic [15:0] integral_temp;
    logic [7:0] derivative_prev;
    logic adc_done_sync1, adc_done_sync2;
    
    always @(posedge sys_clk or negedge rst_n) begin
        if (!rst_n) begin
            adc_start <= 1'b0;
            dac_load <= 1'b0;
            dac_data <= 8'h80;
            integral_accum <= 8'h80;
            derivative_prev <= 8'h80;
            
            // CDC synchronizer stages
            adc_done_sync1 <= 1'b0;
            adc_done_sync2 <= 1'b0;
        end
        else begin
            // CDC synchronizer for adc_valid
            adc_done_sync1 <= adc_valid;
            adc_done_sync2 <= adc_done_sync1;
            
            // Start periodic ADC conversions
            static int conversion_counter = 0;
            conversion_counter = (conversion_counter + 1) % 100;
            
            if (conversion_counter == 0 && !adc_start)
                adc_start <= 1'b1;
            else
                adc_start <= 1'b0;
            
            // Process ADC result when ready
            if (adc_done_sync2) begin
                // Calculate error (setpoint - measured)
                error = setpoint - adc_data;
                
                // Proportional term (gain = 1/4)
                proportional_out = $signed(error) >>> 2;
                
                // Integral term (accumulator)
                integral_temp = $signed(integral_accum) + $signed(error);
                if (integral_temp[15])  // Overflow check
                    integral_accum <= 8'hFF;
                else if (integral_temp[14:8] == 7'b0)
                    integral_accum <= integral_temp[7:0];
                else
                    integral_accum <= 8'h00;
                
                // Derivative term (difference)
                logic [7:0] derivative_out;
                derivative_out = adc_data - derivative_prev;
                derivative_prev <= adc_data;
                
                // Combine outputs (P + I/8 + D)
                logic [9:0] dac_combined;
                dac_combined = $signed(proportional_out) + 
                              ($signed(integral_accum) >>> 3) + 
                              $signed(derivative_out);
                
                // Clamp to 8-bit range
                if (dac_combined[9:8] != 2'b00) begin
                    if (dac_combined[9])
                        dac_data <= 8'h00;
                    else
                        dac_data <= 8'hFF;
                end
                else
                    dac_data <= dac_combined[7:0];
                
                dac_load <= 1'b1;
            end
            else begin
                dac_load <= 1'b0;
            end
        end
    end
    
    // ===========================
    // Clock Generation (100 MHz)
    // ===========================
    initial begin
        sys_clk = 1'b0;
        forever #5 sys_clk = ~sys_clk;
    end
    
    // ===========================
    // Reset and Stimulus
    // ===========================
    initial begin
        rst_n = 1'b0;
        setpoint = 8'h80;  // Mid-range setpoint
        #200 rst_n = 1'b1;
    end
    
    // ===========================
    // Setpoint Profile
    // ===========================
    initial begin
        #5000;
        
        // Test 1: Step to mid-range
        setpoint = 8'h80;  // 1.0V
        #100000;
        
        // Test 2: Step to higher value
        setpoint = 8'hC0;  // 1.5V
        #100000;
        
        // Test 3: Step to lower value
        setpoint = 8'h40;  // 0.5V
        #100000;
        
        // Test 4: Return to mid-range
        setpoint = 8'h80;  // 1.0V
        #100000;
        
        $finish;
    end
    
    // ===========================
    // Waveform Dumping
    // ===========================
    initial begin
        $dumpfile("feedback_control.vcd");
        $dumpvars(1, feedback_control_system_tb);
    end
    
    // ===========================
    // Monitor Performance
    // ===========================
    real  error_voltage;
    real  setpoint_voltage;
    real  measured_voltage;
    
    always @(posedge adc_done_sync2) begin
        setpoint_voltage = $signed(setpoint) / 127.5;
        measured_voltage = $signed(adc_data) / 127.5;
        error_voltage = setpoint_voltage - measured_voltage;
        
        $display("@%0t ns | Setpoint: %0.3fV | Measured: %0.3fV | Error: %0.3fV | DAC: 0x%02h | Integral: 0x%02h", 
                 $time, setpoint_voltage, measured_voltage, error_voltage, dac_data, integral_accum);
    end

endmodule


// =====================================================
// Comprehensive Integration Checklist
// =====================================================
/*

INTEGRATION CHECKLIST FOR ANALOG + RTL DESIGNS:

Before simulation:
□ All analog modules use 'real' type for signals
□ ADC/DAC behavioral models parameterized
□ Timing delays included (CONVERSION_TIME, SETTLING_TIME)
□ Reset logic implemented for all blocks
□ Clock domain crossings have CDC synchronizers
□ Output impedance/loading effects modeled
□ Non-idealities documented in comments

During simulation:
□ Waveforms dumped to VCD file ($dumpfile, $dumpvars)
□ Monitor key signals ($monitor, $display)
□ Check ADC/DAC conversions for correctness
□ Verify RTL respects analog timing requirements
□ Test edge cases (full scale, zero, out-of-range)
□ Validate control loop stability
□ Check for metastability issues

After simulation:
□ Results match expected behavior
□ Performance metrics within spec (settling time, accuracy)
□ No timing violations
□ No reset issues or undefined states
□ Documentation updated
□ Version control committed

COMMON INTEGRATION PATTERNS:

1. ADC → RTL Processor → DAC (Feedback Loop)
   Testbench: analog_input → ADC → [RTL logic] → DAC → analog_output → plant

2. Multiple Analog Inputs
   - Use separate ADC instances for each input
   - Multiplex inputs through single ADC if needed
   - Add separate CDC synchronizers for each

3. Multiple Analog Outputs
   - Use separate DAC instances for each output
   - Can share common timing if outputs update together
   - Ensure proper settling before next update

4. Analog Reference Signals
   - Model bandgap reference with temperature coefficient
   - Include in supply rail simulations
   - Account for PSRR effects

5. Mixed-Signal with Phase-Locked Loop (PLL)
   - ADC times its own clock output
   - Ensure PLL lock before ADC use
   - Model PLL dynamics if important

DEBUGGING TIPS:

If ADC never completes:
  → Check that 'rst_n' is deasserted
  → Verify 'start_conversion' pulse is generated
  → Check simulation runtime is long enough

If ADC gives wrong values:
  → Check REF_VOLTAGE parameter matches analog input range
  → Verify input is properly bounded
  → Print intermediate calculations

If RTL doesn't respond to analog changes:
  → Add CDC synchronizers between analog and digital
  → Check that ADC output is being captured in RTL
  → Verify RTL state machine for proper sequencing

If simulation runs out of time:
  → Reduce total simulation time
  → Increase time step resolution
  → Disable detailed waveform dumping

*/
