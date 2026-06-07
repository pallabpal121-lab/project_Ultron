// ============================================================================
// tb_asic_analog_behavioral.sv
// ============================================================================
// Testbench demonstrating integration of the analog behavioral model
// with RTL design for mixed-signal simulation
// ============================================================================

`timescale 1ns/1ps

module tb_asic_analog_behavioral ();

    // Clock and reset
    logic clk, rst_n;
    
    // Analog channel inputs
    real analog_inputs[7:0];
    
    // Channel control
    logic [2:0] channel_select;
    
    // Analog outputs
    real out_u2, out_u1;
    logic valid;
    
    // ========================================================================
    // Instantiate behavioral model
    // ========================================================================
    
    asic_analog_behavioral_v2 #(
        .NUM_CHANNELS(8),
        .VDD(5.0),
        .GAIN_U1(2.0),
        .GAIN_U2(2.0),
        .CONVERSION_DELAY_NS(100)
    ) u_analog_block (
        .clk(clk),
        .rst_n(rst_n),
        .analog_in(analog_inputs),
        .channel_select(channel_select),
        .out_u2(out_u2),
        .out_u1(out_u1),
        .valid(valid)
    );
    
    // ========================================================================
    // Clock generation (100 MHz)
    // ========================================================================
    
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end
    
    // ========================================================================
    // Reset sequence
    // ========================================================================
    
    initial begin
        rst_n = 1'b0;
        #100;
        rst_n = 1'b1;
    end
    
    // ========================================================================
    // Test stimulus: Sweep through analog inputs
    // ========================================================================
    
    initial begin
        // Initialize inputs
        for (int ch = 0; ch < 8; ch++) begin
            analog_inputs[ch] = 0.0;
        end
        channel_select = 3'h0;
        
        // Wait for reset
        @(posedge rst_n);
        #200;
        
        // Test 1: Ramp input on channel 0
        $display("\n╔════════════════════════════════════════════════════╗");
        $display("║  Analog Behavioral Model Integration Testbench      ║");
        $display("╚════════════════════════════════════════════════════╝\n");
        
        $display("TEST 1: Ramp input voltage on channel 0");
        $display("Time(ns) | Channel | Input(V) | Out_U2(V) | Out_U1(V) | Valid");
        $display("---------+---------+----------+-----------+-----------+-------");
        
        for (real v = 0.0; v <= 2.5; v += 0.5) begin
            analog_inputs[0] = v;
            channel_select = 3'h0;
            
            @(posedge clk);
            #(100ns);  // Allow settling
            @(posedge valid);
            
            $display("%8t | %7d | %8.3f | %9.3f | %9.3f | %d",
                     $time, channel_select, analog_inputs[0], out_u2, out_u1, valid);
            
            #(100ns);
        end
        
        // Test 2: Sweep through all 8 channels
        $display("\n\nTEST 2: Sweep through all 8 channels");
        $display("Time(ns) | Channel | Input(V) | Out_U2(V) | Out_U1(V) | Valid");
        $display("---------+---------+----------+-----------+-----------+-------");
        
        for (int ch = 0; ch < 8; ch++) begin
            analog_inputs[ch] = 1.5 + (ch * 0.25);
            channel_select = ch[2:0];
            
            @(posedge clk);
            #(100ns);
            @(posedge valid);
            
            $display("%8t | %7d | %8.3f | %9.3f | %9.3f | %d",
                     $time, channel_select, analog_inputs[ch], out_u2, out_u1, valid);
            
            #(100ns);
        end
        
        // Test 3: Pulse signal
        $display("\n\nTEST 3: Pulsed input signal");
        $display("Time(ns) | Channel | Input(V) | Out_U2(V) | Out_U1(V) | Valid");
        $display("---------+---------+----------+-----------+-----------+-------");
        
        channel_select = 3'h0;
        
        for (int i = 0; i < 10; i++) begin
            analog_inputs[0] = (i % 2) ? 2.5 : 0.5;  // Pulse: 2.5V, 0.5V, 2.5V, ...
            
            @(posedge clk);
            #(100ns);
            @(posedge valid);
            
            $display("%8t | %7d | %8.3f | %9.3f | %9.3f | %d",
                     $time, channel_select, analog_inputs[0], out_u2, out_u1, valid);
            
            #(200ns);
        end
        
        $display("\n✓ Test complete");
        $finish;
    end
    
    // ========================================================================
    // Waveform dump for viewing in GTKWave or other VCD viewer
    // ========================================================================
    
    initial begin
        $dumpfile("asic_analog_tb.vcd");
        $dumpvars(0, tb_asic_analog_behavioral);
    end

endmodule
