`timescale 1ns/1ps

module asic_256_mode_tb;
    reg         clk;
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
    
    integer i;

    // Instantiate Unit Under Test (UUT)
    asic_256 uut (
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

    // Clock generator (12 ns period -> 83.3 MHz)
    always begin
        #6 clk = ~clk;
    end

    initial begin
        // Initialize inputs
        clk          = 0;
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
        $dumpvars(0, asic_256_mode_tb);

        // Reset sequence
        #24;
        rst = 0;
        #24;

        // Configure frequency dividers to f/2 (41.67 MHz) for all modes
        @(posedge clk);
        cfg_wr = 1;
        for (i = 0; i < 16; i = i + 1) begin
            lane_sel = i;
            f_sel = 4'd0; // Lock to clk/2 (41.67 MHz) for all modes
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

        // Write actuator data once to initialize PWM generators (50% duty cycle)
        data_valid   = 1;
        digital_data = 128'h80808080808080808080808080808080;
        @(posedge clk);
        data_valid   = 0;
        
        // Let the design run in steady-state scanning mode for 2000 ns
        #2000;

    end

`ifndef FUNCTIONAL
    realtime last_edge;
    realtime period;
    initial begin
        last_edge = 0;
        period = 0;
    end
    always @(posedge uut.u_actuators.act_clk[0]) begin
        if (last_edge > 0) begin
            period = $realtime - last_edge;
            $display("[MONITOR] Mode = %d, Actuator Clock Period = %0.3f ns (Freq = %0.3f MHz)", `TARGET_MODE, period, 1000.0 / period);
        end
        last_edge = $realtime;
    end
`endif

endmodule
