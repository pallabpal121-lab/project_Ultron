`timescale 1ns/1ps

// ============================================================
// Power Analysis Testbench for 16-Sensor Design
// Generates one VCD file per mode with real switching activity
// Used with: make power-vcd-compare
// ============================================================
module asic_power_tb;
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

    // Which mode to simulate — set via +define+TEST_MODE=N on iverilog command line
`ifndef TEST_MODE
    `define TEST_MODE 0
`endif

    // Which VCD file to dump — set via +define+VCD_FILE="..." on iverilog command line
`ifndef VCD_FILE
    `define VCD_FILE "dv/work/power_mode0.vcd"
`endif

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
    always #25000 clk = ~clk;

    // PWM reference clock generator (10 MHz -> 100 ns period)
    always #50 clk_pwm = ~clk_pwm;

    // LFSR-like data pattern to generate realistic toggling
    reg [7:0] lfsr;
    always @(posedge clk or posedge rst) begin
        if (rst)
            lfsr <= 8'hA5;
        else
            lfsr <= {lfsr[6:0], lfsr[7] ^ lfsr[5] ^ lfsr[4] ^ lfsr[1]};
    end

    integer i;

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
        $dumpfile(`VCD_FILE);
        $dumpvars(0, asic_power_tb);

        // Reset
        #100000;
        rst = 0;
        #100000;

        // Configure frequency dividers for 4 lanes
        @(posedge clk);
        cfg_wr = 1;
        for (i = 0; i < 4; i = i + 1) begin
            lane_sel = i;
            f_sel = 2'd0; // Lock to clk/2 (41.67 MHz) for all modes
            @(posedge clk);
        end
        cfg_wr = 0;
        @(posedge clk);

        // Set the mode under test
        $display("[POWER TB] Setting Mode = %0d", `TEST_MODE);
        @(posedge clk);
        mode_wr = 1;
        if (`TEST_MODE == 4) begin
            mode_in = 1'b0; // Freeze mode uses Mode 0 baseline
        end else begin
            mode_in = (`TEST_MODE == 1) ? 1'b1 : 1'b0;
        end
        @(posedge clk);
        mode_wr = 0;

        // Let mode settle
        #200000;

        // Run data update cycles with realistic toggling data
        if (`TEST_MODE == 4) begin
            // Freeze mode: assert freeze and let it run
            $display("[POWER TB] Freeze mode — asserting freeze");
            @(posedge clk);
            freeze = 1;
            // Let it idle for the same duration
            repeat (256) begin
                @(posedge clk);
            end
        end else begin
            // Active modes: drive data with LFSR patterns
            case (`TEST_MODE)
                0: begin
                    // Mode 0: Update all 4 duty cycles each cycle
                    repeat (256) begin
                        @(posedge clk);
                        data_valid = 1;
                        digital_data = {lfsr, ~lfsr, lfsr ^ 8'h55, lfsr ^ 8'hAA};
                        @(posedge clk);
                        data_valid = 0;
                    end
                end
                1: begin
                    // Mode 1: Update 2 duty cycles at a time depending on bank (which toggles)
                    repeat (256) begin
                        @(posedge clk);
                        data_valid = 1;
                        digital_data = {16'h0, lfsr, ~lfsr};
                        @(posedge clk);
                        data_valid = 0;
                    end
                end
            endcase
        end

        // Let PWM outputs stabilize
        #500000;

        $display("[POWER TB] Mode %0d simulation complete", `TEST_MODE);
        $finish;
    end

endmodule
