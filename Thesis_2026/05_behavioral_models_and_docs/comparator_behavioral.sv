// Comparator Behavioral Model - Suitable for RTL Integration
// Ideal for threshold detection, hysteresis control, etc.

`timescale 1ns/1ps

module comparator_behavioral #(
    parameter real PROPAGATION_DELAY = 100,  // ns
    parameter real VTH = 0.9,                // Threshold voltage
    parameter real HYSTERESIS = 0.05          // Hysteresis margin
) (
    input  logic clk,
    input  logic rst_n,
    input  real  v_in,      // Input voltage
    input  real  v_ref,     // Reference voltage (default: VTH)
    output logic comparator_out
);

    logic out_temp;
    real v_ref_internal;
    
    // Use provided v_ref or use default VTH
    always @(*) begin
        if (v_ref == 0.0)
            v_ref_internal = VTH;
        else
            v_ref_internal = v_ref;
    end
    
    // Combinational comparator with hysteresis
    always @(*) begin
        if (comparator_out == 1'b0) begin
            // Rising threshold = v_ref + hysteresis/2
            if (v_in > (v_ref_internal + HYSTERESIS/2))
                out_temp = 1'b1;
            else
                out_temp = 1'b0;
        end
        else begin
            // Falling threshold = v_ref - hysteresis/2
            if (v_in < (v_ref_internal - HYSTERESIS/2))
                out_temp = 1'b0;
            else
                out_temp = 1'b1;
        end
    end
    
    // Add propagation delay
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            comparator_out <= 1'b0;
        end
        else begin
            // Simulate propagation delay
            #(PROPAGATION_DELAY);
            comparator_out <= out_temp;
        end
    end

endmodule


// =====================================================
// Precision Comparator with Offset and Gain Errors
// =====================================================
module comparator_advanced #(
    parameter real V_TH_NOMINAL = 0.9,
    parameter real OFFSET_ERROR = 0.01,     // ±10mV offset
    parameter real GAIN_ERROR = 0.02,       // ±2% gain error
    parameter real PROP_DELAY_MIN = 80,     // ns
    parameter real PROP_DELAY_MAX = 150,    // ns
    parameter real HYSTERESIS = 0.05
) (
    input  logic clk,
    input  logic rst_n,
    input  real  v_inp,     // Non-inverting input
    input  real  v_inn,     // Inverting input
    output logic out_n,     // Output (active low option)
    output logic out_p      // Output (active high)
);

    logic out_temp;
    real v_diff;
    real v_offset;
    real propagation_delay;
    
    initial begin
        v_offset = (($random % 200) - 100) * OFFSET_ERROR / 100.0;  // Random offset
    end
    
    always @(*) begin
        // Calculate differential voltage with non-idealities
        v_diff = (v_inp - v_inn) * (1.0 + GAIN_ERROR * ($random % 101 - 50) / 100.0);
        
        // Apply hysteresis
        if (out_p == 1'b0) begin
            if ((v_diff + v_offset) > HYSTERESIS/2)
                out_temp = 1'b1;
            else
                out_temp = 1'b0;
        end
        else begin
            if ((v_diff + v_offset) < -HYSTERESIS/2)
                out_temp = 1'b0;
            else
                out_temp = 1'b1;
        end
    end
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            out_p <= 1'b0;
            out_n <= 1'b1;
        end
        else begin
            // Random propagation delay
            propagation_delay = PROP_DELAY_MIN + 
                               ($random % ($rtoi(PROP_DELAY_MAX - PROP_DELAY_MIN)));
            #(propagation_delay);
            
            out_p <= out_temp;
            out_n <= ~out_temp;
        end
    end

endmodule


// =====================================================
// Regenerative Comparator (with noise immunity)
// =====================================================
module regenerative_comparator #(
    parameter real V_TH = 0.9,
    parameter real NOISE_MARGIN = 0.1,
    parameter real REGENERATION_GAIN = 10.0,
    parameter real SETTLING_TIME = 200
) (
    input  logic clk,
    input  logic rst_n,
    input  real  v_in,
    input  real  v_ref,
    output logic comp_out
);

    real v_regenerated;
    real v_stored;
    logic out_internal;
    
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            comp_out <= 1'b0;
            v_stored <= 0.0;
        end
        else begin
            // Sample input
            v_stored = v_in;
            
            // Regeneration: amplify small signals
            if ((v_stored - v_ref) > 0)
                v_regenerated = REGENERATION_GAIN * (v_stored - v_ref);
            else
                v_regenerated = REGENERATION_GAIN * (v_stored - v_ref);
            
            // Apply noise margin (hysteresis)
            if (comp_out == 1'b0) begin
                if (v_regenerated > NOISE_MARGIN)
                    out_internal = 1'b1;
                else
                    out_internal = 1'b0;
            end
            else begin
                if (v_regenerated < -NOISE_MARGIN)
                    out_internal = 1'b0;
                else
                    out_internal = 1'b1;
            end
            
            // Apply settling delay
            #(SETTLING_TIME);
            comp_out <= out_internal;
        end
    end

endmodule


// =====================================================
// Window Comparator (dual threshold detection)
// =====================================================
module window_comparator #(
    parameter real V_HIGH = 1.2,
    parameter real V_LOW = 0.8
) (
    input  logic clk,
    input  logic rst_n,
    input  real  v_in,
    output logic in_window,    // High when V_LOW < v_in < V_HIGH
    output logic too_high,     // High when v_in > V_HIGH
    output logic too_low       // High when v_in < V_LOW
);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            in_window <= 1'b0;
            too_high <= 1'b0;
            too_low <= 1'b0;
        end
        else begin
            if (v_in > V_HIGH) begin
                in_window <= 1'b0;
                too_high <= 1'b1;
                too_low <= 1'b0;
            end
            else if (v_in < V_LOW) begin
                in_window <= 1'b0;
                too_high <= 1'b0;
                too_low <= 1'b1;
            end
            else begin
                in_window <= 1'b1;
                too_high <= 1'b0;
                too_low <= 1'b0;
            end
        end
    end

endmodule
