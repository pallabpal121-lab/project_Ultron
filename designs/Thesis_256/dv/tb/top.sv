// ========================================================================
// ASIC Top-Level Verification Module
// ========================================================================
`timescale 1ns/1ps

module top;

    // Import UVM and test packages
    import uvm_pkg::*;
    import asic_test_pkg::*;

    // Master clock and reset signals
    reg clk;
    reg clk_pwm;
    reg rst;

    // Instantiate physical interface
    asic_if vif (.clk(clk), .clk_pwm(clk_pwm), .rst(rst));

    // Instantiate Design Under Test (DUT)
    asic_256 #(
        .NUM_SENSORS(16)
    ) dut (
        .clk          (vif.clk),
        .clk_pwm      (vif.clk_pwm),
        .rst          (vif.rst),
        .cfg_wr       (vif.cfg_wr),
        .lane_sel     (vif.lane_sel),
        .f_sel        (vif.f_sel),
        .mode_wr      (vif.mode_wr),
        .mode_in      ({1'b0, vif.mode_in}),
        .data_valid   (vif.data_valid),
        .digital_data (vif.digital_data),
        .freeze       (vif.freeze),
        .sensor_sel   (vif.sensor_sel),
        .pwm_out      (vif.pwm_out)
    );

    // Master clock generator (20 kHz -> 50 us period -> 50000 ns)
    always begin
        #25000 clk = ~clk;
    end

    // PWM clock generator (10 MHz -> 100 ns period)
    always begin
        #50 clk_pwm = ~clk_pwm;
    end

    // Reset sequence generator
    initial begin
        clk = 1'b0;
        clk_pwm = 1'b0;
        rst = 1'b1;
        #100000;
        @(posedge clk);
        rst = 1'b0;
    end

    // Waveform VCD file dumping
    initial begin
        $dumpfile("dv/work/uvm_waveform.vcd");
        $dumpvars(0, top);
    end

    // Test runner entry point
    initial begin
        // Store physical interface handle in UVM Configuration Database
        uvm_config_db#(virtual asic_if)::set(null, "*", "vif", vif);
        
        // Start UVM test execution (takes test name from command line +UVM_TESTNAME)
        run_test();
    end

endmodule
