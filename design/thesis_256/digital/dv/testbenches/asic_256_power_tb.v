`timescale 1ns/1ps

// ============================================================
// Power Analysis Testbench
// Generates one VCD file per mode with real switching activity
// Used with: make power-vcd-compare
// ============================================================
module asic_256_power_tb;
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

    // Which mode to simulate — set via +define+MODE=N on iverilog command line
`ifndef TEST_MODE
    `define TEST_MODE 0
`endif

    // Which VCD file to dump — set via +define+VCD_FILE="..." on iverilog command line
`ifndef VCD_FILE
    `define VCD_FILE "dv/work/power_mode0.vcd"
`endif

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

    integer cycle_count;
    integer bank_idx;

    initial begin
        // Initialize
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
        cycle_count  = 0;
        bank_idx     = 0;

        // VCD dumping
        $dumpfile(`VCD_FILE);
        $dumpvars(0, asic_256_power_tb);

        // Reset
        #100000;
        rst = 0;
        #100000;

        // Configure frequency dividers for 16 lanes (same config as main TB)
        @(posedge clk);
        cfg_wr = 1;
        lane_sel = 4'd0;  f_sel = 4'd1; @(posedge clk);
        lane_sel = 4'd1;  f_sel = 4'd2; @(posedge clk);
        lane_sel = 4'd2;  f_sel = 4'd3; @(posedge clk);
        lane_sel = 4'd3;  f_sel = 4'd0; @(posedge clk);
        lane_sel = 4'd4;  f_sel = 4'd1; @(posedge clk);
        lane_sel = 4'd5;  f_sel = 4'd2; @(posedge clk);
        lane_sel = 4'd6;  f_sel = 4'd3; @(posedge clk);
        lane_sel = 4'd7;  f_sel = 4'd0; @(posedge clk);
        lane_sel = 4'd8;  f_sel = 4'd1; @(posedge clk);
        lane_sel = 4'd9;  f_sel = 4'd2; @(posedge clk);
        lane_sel = 4'd10; f_sel = 4'd3; @(posedge clk);
        lane_sel = 4'd11; f_sel = 4'd0; @(posedge clk);
        lane_sel = 4'd12; f_sel = 4'd1; @(posedge clk);
        lane_sel = 4'd13; f_sel = 4'd2; @(posedge clk);
        lane_sel = 4'd14; f_sel = 4'd3; @(posedge clk);
        lane_sel = 4'd15; f_sel = 4'd0; @(posedge clk);
        cfg_wr = 0;

        // Set the mode under test
        $display("[POWER TB] Setting Mode = %0d", `TEST_MODE);
        @(posedge clk);
        mode_wr = 1;
        mode_in = `TEST_MODE;
        @(posedge clk);
        mode_wr = 0;

        // Let mode settle
        #200000;

        // Run 256 data update cycles with realistic toggling data
        // This ensures enough switching activity for accurate power measurement
        if (`TEST_MODE == 4) begin
            // Freeze mode: assert freeze and let it run
            $display("[POWER TB] Freeze mode — asserting freeze");
            @(posedge clk);
            freeze = 1;
            // Let it idle for the same duration as active modes
            repeat (256) begin
                @(posedge clk);
            end
        end else begin
            // Active modes: drive data with LFSR patterns
            case (`TEST_MODE)
                0: begin
                    // Mode 0: All 16 actuators updated each cycle
                    repeat (256) begin
                        @(posedge clk);
                        data_valid = 1;
                        digital_data = {lfsr, ~lfsr, lfsr ^ 8'h55, lfsr ^ 8'hAA,
                                        lfsr + 8'd1, lfsr + 8'd2, lfsr + 8'd3, lfsr + 8'd4,
                                        lfsr + 8'd5, lfsr + 8'd6, lfsr + 8'd7, lfsr + 8'd8,
                                        lfsr + 8'd9, lfsr + 8'd10, lfsr + 8'd11, lfsr + 8'd12};
                        @(posedge clk);
                        data_valid = 0;
                    end
                end
                1: begin
                    // Mode 1: 8 actuators per bank, 2 banks
                    repeat (256) begin
                        @(posedge clk);
                        data_valid = 1;
                        digital_data = {64'h0, lfsr, ~lfsr, lfsr ^ 8'h55, lfsr ^ 8'hAA,
                                        lfsr + 8'd1, lfsr + 8'd2, lfsr + 8'd3, lfsr + 8'd4};
                        @(posedge clk);
                        data_valid = 0;
                    end
                end
                2: begin
                    // Mode 2: 4 actuators per bank, 4 banks
                    repeat (256) begin
                        @(posedge clk);
                        data_valid = 1;
                        digital_data = {96'h0, lfsr, ~lfsr, lfsr ^ 8'h55, lfsr ^ 8'hAA};
                        @(posedge clk);
                        data_valid = 0;
                    end
                end
                3: begin
                    // Mode 3: 2 actuators per bank, 8 banks
                    repeat (256) begin
                        @(posedge clk);
                        data_valid = 1;
                        digital_data = {112'h0, lfsr, ~lfsr};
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
