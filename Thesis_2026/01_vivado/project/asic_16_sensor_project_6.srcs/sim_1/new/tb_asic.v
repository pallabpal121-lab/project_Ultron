`timescale 1ns/1ps

module tb_asic;

    // Inputs
    reg clk;
    reg rst;
    reg cfg_wr;
    reg [1:0] lane_sel;
    reg [1:0] f_sel;
    reg mode_wr;
    reg mode_in;
    reg data_valid;
    reg [31:0] digital_data;
    reg freeze;

    // Outputs
    wire [15:0] sensor_sel;
    wire [3:0] pwm_out;

    // Instantiate DUT
    asic dut (
        .clk          (clk),
        .rst          (rst),
        .cfg_wr       (cfg_wr),
        .lane_sel     (lane_sel),
        .f_sel        (f_sel),
        .mode_wr      (mode_wr),
        .mode_in      (mode_in),
        .data_valid   (data_valid),
        .digital_data (digital_data),
        .freeze       (freeze),
        .sensor_sel   (sensor_sel),
        .pwm_out      (pwm_out)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 100MHz
    end

    // Test sequence
    initial begin
        $display("========================================");
        $display("  ASIC TESTBENCH START");
        $display("========================================");
        
        // Initialize
        rst = 1;
        cfg_wr = 0;
        lane_sel = 0;
        f_sel = 0;
        mode_wr = 0;
        mode_in = 0;
        data_valid = 0;
        digital_data = 0;
        freeze = 0;
        
        // Release reset
        #100;
        rst = 0;
        $display("[%0t] Reset released", $time);
        
        // Wait for stabilization
        #50;
        
        // Configure Mode 0 (4x4)
        $display("\n[%0t] Configuring Mode 0 (4x4)", $time);
        @(posedge clk);
        mode_wr = 1;
        mode_in = 0;
        @(posedge clk);
        mode_wr = 0;
        
        // Configure lanes
        $display("[%0t] Configuring lanes", $time);
        repeat(4) @(posedge clk);
        cfg_wr = 1;
        lane_sel = 0; f_sel = 0;
        @(posedge clk);
        lane_sel = 1; f_sel = 1;
        @(posedge clk);
        lane_sel = 2; f_sel = 2;
        @(posedge clk);
        lane_sel = 3; f_sel = 3;
        @(posedge clk);
        cfg_wr = 0;
        
        // Send data in Mode 0
        $display("\n[%0t] Sending data in Mode 0", $time);
        repeat(10) @(posedge clk);
        data_valid = 1;
        digital_data = 32'h10203040;
        $display("[%0t] Data = 0x%08h", $time, digital_data);
        @(posedge clk);
        data_valid = 0;
        
        // Observe outputs
        repeat(500) @(posedge clk);
        $display("[%0t] sensor_sel = 0x%04h, pwm_out = 0b%04b", 
                 $time, sensor_sel, pwm_out);
        
        // Switch to Mode 1 (2x8)
        $display("\n[%0t] Switching to Mode 1 (2x8)", $time);
        @(posedge clk);
        mode_wr = 1;
        mode_in = 1;
        @(posedge clk);
        mode_wr = 0;
        
        // Send data Bank 0
        repeat(50) @(posedge clk);
        $display("[%0t] Sending Bank 0 data", $time);
        data_valid = 1;
        digital_data = 32'hAABBCCDD;
        $display("[%0t] Data = 0x%08h", $time, digital_data);
        @(posedge clk);
        data_valid = 0;
        
        // Send data Bank 1
        repeat(50) @(posedge clk);
        $display("[%0t] Sending Bank 1 data", $time);
        data_valid = 1;
        digital_data = 32'h11223344;
        $display("[%0t] Data = 0x%08h", $time, digital_data);
        @(posedge clk);
        data_valid = 0;
        
        // Test freeze
        repeat(100) @(posedge clk);
        $display("\n[%0t] Testing FREEZE", $time);
        freeze = 1;
        repeat(50) @(posedge clk);
        $display("[%0t] During freeze: pwm_out = 0b%04b", $time, pwm_out);
        freeze = 0;
        $display("[%0t] Freeze released", $time);
        
        // Continue running
        repeat(500) @(posedge clk);
        
        $display("\n========================================");
        $display("  TESTBENCH COMPLETE");
        $display("  Final sensor_sel = 0x%04h", sensor_sel);
        $display("  Final pwm_out = 0b%04b", pwm_out);
        $display("========================================\n");
        
        $finish;
    end

    // Timeout
    initial begin
        #50000;
        $display("\nSimulation timeout!");
        $finish;
    end

endmodule