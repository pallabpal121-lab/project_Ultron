`timescale 1ns/1ps

module asic_mode_tb;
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
    
    integer i;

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

        // VCD dumping
        $dumpfile("dv/work/waveform_mode.vcd");
        $dumpvars(0, asic_mode_tb);

        // Reset sequence
        #100000;
        rst = 0;
        #100000;

        // Configure frequency dividers to f/2 (41.67 MHz) for all modes
        @(posedge clk);
        cfg_wr = 1;
        for (i = 0; i < 4; i = i + 1) begin
            lane_sel = i;
            f_sel = 2'd0; // Lock to clk/2 (41.67 MHz) for all modes
            @(posedge clk);
        end
        cfg_wr = 0;
        @(posedge clk);

        // Configure operational mode using macro
        mode_wr = 1;
        mode_in = `TARGET_MODE;
        @(posedge clk);
        mode_wr = 0;
        @(posedge clk);

        // Write actuator data once to initialize PWM generators
        data_valid   = 1;
        digital_data = 32'hFF00FF00;
        @(posedge clk);
        data_valid   = 0;
        
        // Let the design run in steady-state scanning mode for 500000 ns
        #500000;


    end

`ifndef FUNCTIONAL
    realtime last_edge;
    realtime period;
    initial begin
        last_edge = 0;
        period = 0;
    end
    always @(posedge uut.u_actuators.clk0) begin
        if (last_edge > 0) begin
            period = $realtime - last_edge;
            $display("[MONITOR] Mode = %d, Actuator Clock Period = %0.3f ns (Freq = %0.3f MHz)", `TARGET_MODE, period, 1000.0 / period);
        end
        last_edge = $realtime;
    end
`endif

endmodule
