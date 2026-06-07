`timescale 1ns/1ps

module asic_256_tb;
    reg         clk;
    reg         clk_pwm;
    reg         rst;
    reg         cfg_wr;
    reg  [3:0]  lane_sel;
    reg  [3:0]  f_sel;
    reg         mode_wr;
    reg  [1:0]  mode_in;
    reg         data_valid;
    reg  [127:0] digital_data;
    reg         freeze;
    
    wire [255:0] sensor_sel;
    wire [15:0]  pwm_out;

    // Instantiate Unit Under Test (UUT)
    asic_256 uut (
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
        $dumpvars(0, asic_256_tb);

        // Reset sequence (wait for clock cycles before deassertion)
        #100000;
        rst = 0;
        #100000;

        // Configure frequency dividers for the 16 lanes
        $display("[TB INFO] Starting configuration write for 16 lanes...");
        @(posedge clk);
        cfg_wr   = 1;
        lane_sel = 4'd0;  f_sel = 2'd1; @(posedge clk);
        lane_sel = 4'd1;  f_sel = 2'd2; @(posedge clk);
        lane_sel = 4'd2;  f_sel = 2'd3; @(posedge clk);
        lane_sel = 4'd3;  f_sel = 2'd0; @(posedge clk);
        lane_sel = 4'd4;  f_sel = 2'd1; @(posedge clk);
        lane_sel = 4'd5;  f_sel = 2'd2; @(posedge clk);
        lane_sel = 4'd6;  f_sel = 2'd3; @(posedge clk);
        lane_sel = 4'd7;  f_sel = 2'd0; @(posedge clk);
        lane_sel = 4'd8;  f_sel = 2'd1; @(posedge clk);
        lane_sel = 4'd9;  f_sel = 2'd2; @(posedge clk);
        lane_sel = 4'd10; f_sel = 2'd3; @(posedge clk);
        lane_sel = 4'd11; f_sel = 2'd0; @(posedge clk);
        lane_sel = 4'd12; f_sel = 2'd1; @(posedge clk);
        lane_sel = 4'd13; f_sel = 2'd2; @(posedge clk);
        lane_sel = 4'd14; f_sel = 2'd3; @(posedge clk);
        lane_sel = 4'd15; f_sel = 2'd0; @(posedge clk);
        cfg_wr   = 0;

        // Configure operational mode to Mode 0 (16x16)
        $display("[TB INFO] Setting operation mode to Mode 0...");
        @(posedge clk);
        mode_wr = 1;
        mode_in = 2'd0;
        @(posedge clk);
        mode_wr = 0;

        // Write digital actuator data (Mode 0 uses 1 sample/lane, all 16 channels)
        $display("[TB INFO] Writing digital actuator data for Mode 0...");
        @(posedge clk);
        data_valid   = 1;
        digital_data = 128'hFF00FF00FF00FF00FF00FF00FF00FF00;
        @(posedge clk);
        data_valid   = 0;

        // Let simulation run and watch PWM output
        $display("[TB INFO] Simulating PWM output in Mode 0...");
        #200000;

        // Change mode to Mode 1 (32x8, 8 lanes active, 2 samples per lane)
        $display("[TB INFO] Setting operation mode to Mode 1...");
        @(posedge clk);
        mode_wr = 1;
        mode_in = 2'd1;
        @(posedge clk);
        mode_wr = 0;

        // Write first bank of actuator data
        $display("[TB INFO] Writing Mode 1 Bank 0 actuator data...");
        @(posedge clk);
        data_valid   = 1;
        digital_data = 128'h000000000000000055AA55AA55AA55AA;
        @(posedge clk);
        data_valid   = 0;
        #100000;

        // Write second bank of actuator data
        $display("[TB INFO] Writing Mode 1 Bank 1 actuator data...");
        @(posedge clk);
        data_valid   = 1;
        digital_data = 128'h0000000000000000AA55AA55AA55AA55;
        @(posedge clk);
        data_valid   = 0;
        #200000;

        // Change mode to Mode 2 (64x4, 4 lanes active, 4 samples per lane)
        $display("[TB INFO] Setting operation mode to Mode 2...");
        @(posedge clk);
        mode_wr = 1;
        mode_in = 2'd2;
        @(posedge clk);
        mode_wr = 0;

        // Write 4 banks of actuator data
        @(posedge clk); data_valid = 1; digital_data = 128'h00000000000000000000000011111111; @(posedge clk); data_valid = 0; #50000;
        @(posedge clk); data_valid = 1; digital_data = 128'h00000000000000000000000022222222; @(posedge clk); data_valid = 0; #50000;
        @(posedge clk); data_valid = 1; digital_data = 128'h00000000000000000000000033333333; @(posedge clk); data_valid = 0; #50000;
        @(posedge clk); data_valid = 1; digital_data = 128'h00000000000000000000000044444444; @(posedge clk); data_valid = 0; #50000;
        #200000;

        // Change mode to Mode 3 (128x2, 2 lanes active, 8 samples per lane)
        $display("[TB INFO] Setting operation mode to Mode 3...");
        @(posedge clk);
        mode_wr = 1;
        mode_in = 2'd3;
        @(posedge clk);
        mode_wr = 0;

        // Write 8 banks of actuator data
        @(posedge clk); data_valid = 1; digital_data = 128'h00000000000000000000000000000101; @(posedge clk); data_valid = 0; #30000;
        @(posedge clk); data_valid = 1; digital_data = 128'h00000000000000000000000000000202; @(posedge clk); data_valid = 0; #30000;
        @(posedge clk); data_valid = 1; digital_data = 128'h00000000000000000000000000000303; @(posedge clk); data_valid = 0; #30000;
        @(posedge clk); data_valid = 1; digital_data = 128'h00000000000000000000000000000404; @(posedge clk); data_valid = 0; #30000;
        @(posedge clk); data_valid = 1; digital_data = 128'h00000000000000000000000000000505; @(posedge clk); data_valid = 0; #30000;
        @(posedge clk); data_valid = 1; digital_data = 128'h00000000000000000000000000000606; @(posedge clk); data_valid = 0; #30000;
        @(posedge clk); data_valid = 1; digital_data = 128'h00000000000000000000000000000707; @(posedge clk); data_valid = 0; #30000;
        @(posedge clk); data_valid = 1; digital_data = 128'h00000000000000000000000000000808; @(posedge clk); data_valid = 0; #30000;
        #200000;

        // Freeze design operation
        $display("[TB INFO] Toggling freeze signal...");
        @(posedge clk);
        freeze = 1;
        #200000;
        @(posedge clk);
        freeze = 0;
        #200000;

        $display("[TB INFO] Simulation finished successfully.");
        $finish;
    end

endmodule
