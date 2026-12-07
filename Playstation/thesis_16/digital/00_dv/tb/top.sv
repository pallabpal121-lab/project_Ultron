// ========================================================================
// ASIC Top-Level Verification Module
// ========================================================================
`timescale 1ns/1ps

module top;

    // Import UVM and test packages
    import uvm_pkg::*;
    import asic_test_pkg::*;

    // Single 20 MHz crystal clock and reset signals
    reg clk;
    reg rst;

    // Instantiate physical interface
    asic_if vif (.clk(clk), .rst(rst));

    // Instantiate Design Under Test (DUT)
    asic dut (
        .clk          (vif.clk),
        .rst          (vif.rst),
        .cfg_wr       (vif.cfg_wr),
        .lane_sel     (vif.lane_sel),
        .f_sel        (vif.f_sel),
        .mode_wr      (vif.mode_wr),
        .mode_in      (vif.mode_in),
        .data_valid   (vif.data_valid),
        .digital_data (vif.digital_data),
        .freeze       (vif.freeze),
        .sensor_sel   (vif.sensor_sel),
        .pwm_out      (vif.pwm_out)
    );

    // Single 20 MHz crystal clock generator (50 ns period)
    always begin
        #25 clk = ~clk;
    end

    // Reset sequence generator
    initial begin
        clk = 1'b0;
        rst = 1'b1;
        #250;
        @(posedge clk);
        rst = 1'b0;
    end

    // Waveform VCD file dumping (opt-in via +DUMP to avoid huge VCD files during regression)
    initial begin
        if ($test$plusargs("DUMP")) begin
            $dumpfile("uvm_waveform.vcd");
            $dumpvars(0, top);
        end
    end

    // Test runner entry point
    initial begin
        // Store physical interface handle in UVM Configuration Database
        uvm_config_db#(virtual asic_if)::set(null, "*", "vif", vif);
        
        // Start UVM test execution (takes test name from command line +UVM_TESTNAME)
        run_test();
    end

endmodule
