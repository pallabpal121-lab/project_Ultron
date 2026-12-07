`timescale 1ns/1ps

`ifndef TARGET_MODE
    `define TARGET_MODE 0
`endif

module asic_mode_tb;
    reg         clk;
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

    // Single 20 MHz crystal clock generator (50 ns period)
    always begin
        #25 clk = ~clk;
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
        $dumpfile("waveform_mode.vcd");
        $dumpvars(0, asic_mode_tb);

        // Reset sequence
        #250;
        rst = 0;
        #250;

        // Configure frequency dividers to f_sel=0 (20 kHz / 2 = 10 kHz) for all lanes
        @(posedge clk);
        cfg_wr = 1;
        for (i = 0; i < 4; i = i + 1) begin
            lane_sel = i;
            f_sel = 2'd0;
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
        $display("[MODE TB] Target Mode %0d completed cleanly: sensor_sel=0x%04h pwm_out=%04b", `TARGET_MODE, sensor_sel, pwm_out);
        $finish;
    end

endmodule
