`timescale 1ns/1ps

module asic_tb;
    reg         clk;
    reg         clk_pwm;
    reg         rst;
    reg         cfg_wr;
    reg  [1:0]  lane_sel;
    reg  [1:0]  f_sel;
    reg         mode_wr;
    reg         mode_in;
    reg         data_valid;
    reg  [31:0] digital_data;
    reg         freeze;
    
    wire [15:0] sensor_sel;
    wire [3:0]  pwm_out;

    // Instantiate Unit Under Test (UUT)
    asic uut (
        .clk          (clk),
        .clk_pwm      (clk_pwm),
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

    // Master clock generator (20 kHz -> 50 us period -> 50000 ns)
    always begin
        #25000 clk = ~clk;
    end

    // PWM reference clock generator (10 MHz -> 100 ns period)
    always begin
        #50 clk_pwm = ~clk_pwm;
    end

    initial begin
        // Initialize inputs
        clk          = 0;
        clk_pwm      = 0;
        rst          = 1;
        cfg_wr       = 0;
        lane_sel     = 0;
        f_sel        = 0;
        mode_wr      = 0;
        mode_in      = 0;
        data_valid   = 0;
        digital_data = 0;
        freeze       = 0;

        // VCD dumping for waveform visualization
        $dumpfile("dv/work/waveform.vcd");
        $dumpvars(0, asic_tb);

        // Reset sequence
        #100000;
        rst = 0;
        #100000;

        // Configure frequency dividers for the lanes
        $display("[TB INFO] Starting configuration write...");
        @(posedge clk);
        cfg_wr   = 1;
        lane_sel = 2'd0;
        f_sel    = 2'd1;
        @(posedge clk);
        lane_sel = 2'd1;
        f_sel    = 2'd2;
        @(posedge clk);
        lane_sel = 2'd2;
        f_sel    = 2'd3;
        @(posedge clk);
        lane_sel = 2'd3;
        f_sel    = 2'd0;
        @(posedge clk);
        cfg_wr   = 0;

        // Configure operational mode
        $display("[TB INFO] Setting operation mode...");
        @(posedge clk);
        mode_wr = 1;
        mode_in = 1;
        @(posedge clk);
        mode_wr = 0;

        // Write digital actuator data
        $display("[TB INFO] Writing digital actuator data...");
        @(posedge clk);
        data_valid   = 1;
        digital_data = 32'h00FF_00FF; // Actuator compare values
        @(posedge clk);
        data_valid   = 0;

        // Let simulation run and watch PWM output
        $display("[TB INFO] Simulating PWM output...");
        #200000;

        // Freeze design operation
        $display("[TB INFO] Toggling freeze signal...");
        @(posedge clk);
        freeze = 1;
        #100000;
        @(posedge clk);
        freeze = 0;
        #200000;

        $display("[TB INFO] Simulation finished successfully.");
        $finish;
    end

endmodule
