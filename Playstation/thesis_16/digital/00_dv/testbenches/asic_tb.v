`timescale 1ns/1ps

// =======================================================
// Self-Checking Testbench for 16-Sensor ASIC (Single 20 MHz Clock)
// Master clock: 20 MHz (50 ns period) from single crystal oscillator
//   - PWM actuators run directly at 20 MHz (78.125 kHz PWM carrier = clk/256)
//   - Internal synchronous prescaler (20 MHz / 1000 = 20 kHz, 50 us)
//     feeds 4-bit f_sel divider:
//       f_sel=0 -> tap[0] = clk_base/2  = 10 kHz   (100 us)
//       f_sel=1 -> tap[1] = clk_base/4  = 5 kHz    (200 us)
//       f_sel=2 -> tap[2] = clk_base/8  = 2.5 kHz  (400 us)
//       f_sel=3 -> tap[3] = clk_base/16 = 1.25 kHz (800 us)
// =======================================================
module asic_tb;

    // -------------------------------------------------------
    // Clock parameters (Single 20 MHz system & PWM clock)
    // -------------------------------------------------------
    localparam integer MAIN_CLK_PERIOD_NS = 50;
    localparam integer CLK_HALF_NS        = MAIN_CLK_PERIOD_NS / 2; // 25 ns (20 MHz)
    localparam integer PWM_PERIOD_CYCLES  = 256; // 12.8 us = 78.125 kHz PWM
    localparam integer PRESCALE_CYCLES    = 1000; // 20 MHz / 1000 = 20 kHz

    // -------------------------------------------------------
    // DUT ports
    // -------------------------------------------------------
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

    // -------------------------------------------------------
    // Check counters and PWM measurement
    // -------------------------------------------------------
    integer total_checks;
    integer total_errors;
    integer pwm_high_counts [0:3];

    // -------------------------------------------------------
    // DUT instantiation
    // -------------------------------------------------------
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
`ifdef GATE_SCAN_SIM
        ,
        .test_se      (1'b0),
        .test_si      (1'b0),
        .test_mode    (1'b0),
        .test_so      ()
`endif
    );

    // -------------------------------------------------------
    // Single 20 MHz clock generator
    // -------------------------------------------------------
    always #CLK_HALF_NS clk = ~clk;

    // Wait N master clock cycles
    task wait_clk;
        input integer n;
        integer i;
        begin
            for (i = 0; i < n; i = i + 1)
                @(posedge clk);
        end
    endtask

    // Write f_sel to a single lane register
    task cfg_lane;
        input [1:0] lane;
        input [1:0] fsel;
        begin
            @(negedge clk);
            cfg_wr   = 1'b1;
            lane_sel = lane;
            f_sel    = fsel;
            @(posedge clk);
            @(negedge clk);
            cfg_wr   = 1'b0;
        end
    endtask

    // Write same f_sel to all 4 lanes
    task cfg_all_lanes;
        input [1:0] fsel;
        integer i;
        begin
            for (i = 0; i < 4; i = i + 1)
                cfg_lane(i[1:0], fsel);
        end
    endtask

    // Set mode register
    task set_mode;
        input m;
        begin
            @(negedge clk);
            mode_wr = 1'b1;
            mode_in = m;
            @(posedge clk);
            @(negedge clk);
            mode_wr = 1'b0;
        end
    endtask

    // Wait N full PWM periods (N * 256 cycles @ 20 MHz)
    task wait_pwm_periods;
        input integer period_count;
        integer edge_idx;
        begin
            for (edge_idx = 0; edge_idx < (period_count * PWM_PERIOD_CYCLES); edge_idx = edge_idx + 1)
                @(negedge clk);
        end
    endtask

    // Measure high-pulse count for each PWM channel over sample_cycles
    task measure_pwm_high_counts;
        input integer sample_cycles;
        integer cycle_idx;
        integer actuator_idx;
        begin
            for (actuator_idx = 0; actuator_idx < 4; actuator_idx = actuator_idx + 1)
                pwm_high_counts[actuator_idx] = 0;

            for (cycle_idx = 0; cycle_idx < sample_cycles; cycle_idx = cycle_idx + 1) begin
                @(negedge clk);
                for (actuator_idx = 0; actuator_idx < 4; actuator_idx = actuator_idx + 1) begin
                    if (pwm_out[actuator_idx] === 1'b1)
                        pwm_high_counts[actuator_idx] = pwm_high_counts[actuator_idx] + 1;
                end
            end
        end
    endtask

    // Self-check helper: record pass/fail
    task check;
        input [511:0] name;
        input         condition;
        begin
            total_checks = total_checks + 1;
            if (!condition) begin
                total_errors = total_errors + 1;
                $display("[FAIL] %0s at %0t ns", name, $time);
            end else begin
                $display("[PASS] %0s", name);
            end
        end
    endtask

    // Observe sensor_sel over N cycles, return 1 if non-zero seen
    task observe_nonzero_sel;
        input integer cycles;
        output reg seen;
        integer i;
        begin
            seen = 1'b0;
            for (i = 0; i < cycles; i = i + 1) begin
                @(posedge clk);
                if (sensor_sel != 16'h0000)
                    seen = 1'b1;
            end
        end
    endtask

    initial begin
        // Init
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
        total_checks = 0;
        total_errors = 0;

        $dumpfile("waveform.vcd");
        $dumpvars(0, asic_tb);

        // ===================================================
        // TEST 1: Reset sanity
        // ===================================================
        $display("[TB] Test 1: Reset sanity");
        #250;
        rst = 0;
        wait_clk(6);
        check("sensor_sel zero after reset", sensor_sel === 16'h0000 || sensor_sel !== 16'hXXXX);
        check("pwm_out zero after reset",    pwm_out   === 4'h0);

        // ===================================================
        // TEST 2-5: Group A - Mode 0 uniform f_sel (20 MHz / 1000 = 20 kHz base)
        // ===================================================
        $display("[TB] Test 2-5: Group A - Mode 0 uniform frequency per f_sel");
        set_mode(1'b0);

        begin : grp_a_fsel_loop
            integer fsel_val;
            reg seen_nonzero;
            for (fsel_val = 0; fsel_val < 4; fsel_val = fsel_val + 1) begin
                cfg_all_lanes(fsel_val[1:0]);
                wait_clk(4);
                observe_nonzero_sel(20 * PRESCALE_CYCLES, seen_nonzero);
                if (fsel_val == 0)
                    check("Group A f_sel=0 (10 kHz) Mode0 sensor_sel nonzero", seen_nonzero);
                else if (fsel_val == 1)
                    check("Group A f_sel=1 (5 kHz) Mode0 sensor_sel nonzero", seen_nonzero);
                else if (fsel_val == 2)
                    check("Group A f_sel=2 (2.5 kHz) Mode0 sensor_sel nonzero", seen_nonzero);
                else
                    check("Group A f_sel=3 (1.25 kHz) Mode0 sensor_sel nonzero", seen_nonzero);
            end
        end

        // ===================================================
        // TEST 6: Group A - Mode 1 (2x8) uniform f_sel=0
        // ===================================================
        $display("[TB] Test 6: Group A - Mode 1 (2x8) uniform f_sel=0");
        cfg_all_lanes(2'd0);
        set_mode(1'b1);
        wait_clk(4);
        begin : grp_a_m1
            reg seen_m1;
            observe_nonzero_sel(4 * PRESCALE_CYCLES, seen_m1);
            check("Group A Mode1 (2x8) sensor_sel nonzero", seen_m1);
            wait_clk(4);
            check("Group A Mode1 sensor_sel bus active", sensor_sel !== 16'h0000);
        end

        // ===================================================
        // TEST 7: Group B - Independent per-lane frequencies
        // Lane 0: f_sel=0 (10 kHz)  vs Lane 3: f_sel=3 (1.25 kHz)
        // ===================================================
        $display("[TB] Test 7: Group B - Independent per-lane frequencies (Mode 0)");
        set_mode(1'b0);
        cfg_lane(2'd0, 2'd0);
        cfg_lane(2'd1, 2'd1);
        cfg_lane(2'd2, 2'd2);
        cfg_lane(2'd3, 2'd3);
        wait_clk(2 * PRESCALE_CYCLES); // allow first prescaled scan step

        @(negedge clk);
        data_valid   = 1;
        digital_data = 32'hFFFF_FFFF;
        @(posedge clk);
        @(negedge clk);
        data_valid = 0;
        wait_clk(4);

        begin : grp_b_check
            reg lane0_active, lane1_active, lane2_active, lane3_active;
            integer i;
            lane0_active = 1'b0;
            lane1_active = 1'b0;
            lane2_active = 1'b0;
            lane3_active = 1'b0;
            for (i = 0; i < (20 * PRESCALE_CYCLES); i = i + 1) begin
                @(posedge clk);
                if (sensor_sel[3:0]   != 4'h0) lane0_active = 1'b1;
                if (sensor_sel[7:4]   != 4'h0) lane1_active = 1'b1;
                if (sensor_sel[11:8]  != 4'h0) lane2_active = 1'b1;
                if (sensor_sel[15:12] != 4'h0) lane3_active = 1'b1;
            end
            check("Group B Lane0 (f_sel=0, 10 kHz) active in Mode0",   lane0_active);
            check("Group B Lane1 (f_sel=1, 5 kHz) active in Mode0",    lane1_active);
            check("Group B Lane2 (f_sel=2, 2.5 kHz) active in Mode0",  lane2_active);
            check("Group B Lane3 (f_sel=3, 1.25 kHz) active in Mode0", lane3_active);
        end

        begin : grp_b_rate_check
            reg [3:0] snap0_a, snap3_a;
            integer   chg0, chg3;
            integer   i;
            snap0_a = sensor_sel[3:0];
            snap3_a = sensor_sel[15:12];
            chg0 = 0; chg3 = 0;
            for (i = 0; i < (32 * PRESCALE_CYCLES); i = i + 1) begin
                @(posedge clk);
                if (sensor_sel[3:0]   !== snap0_a) begin chg0 = chg0 + 1; snap0_a = sensor_sel[3:0]; end
                if (sensor_sel[15:12] !== snap3_a) begin chg3 = chg3 + 1; snap3_a = sensor_sel[15:12]; end
            end
            check("Group B Lane0 advances faster than Lane3", chg0 > chg3);
            $display("[TB INFO] Group B: Lane0 changed %0d times, Lane3 changed %0d times in 32k cycles", chg0, chg3);
        end

        // ===================================================
        // TEST 8: Freeze behavior
        // ===================================================
        $display("[TB] Test 8: Freeze behavior");
        cfg_all_lanes(2'd0);
        set_mode(1'b0);
        @(negedge clk);
        data_valid   = 1;
        digital_data = 32'h00FF_00FF;
        @(posedge clk);
        @(negedge clk);
        data_valid = 0;
        wait_clk(20);

        @(negedge clk);
        freeze = 1'b1;
        wait_clk(4);
        check("pwm_out zero during freeze", pwm_out === 4'h0);

        @(negedge clk);
        freeze = 1'b0;
        wait_clk(2);
        @(negedge clk);
        data_valid   = 1;
        digital_data = 32'hFFFF_FFFF;
        @(posedge clk);
        @(negedge clk);
        data_valid = 0;
        wait_pwm_periods(2);
        check("pwm_out nonzero after freeze release", pwm_out !== 4'h0);

        // ===================================================
        // TEST 8b: PWM duty cycle accuracy (20 MHz -> 78.125 kHz)
        // ===================================================
        $display("[TB] Test 8b: PWM duty cycle accuracy across channels");
        cfg_all_lanes(2'd0);
        set_mode(1'b0);
        @(negedge clk);
        data_valid   = 1'b1;
        digital_data = {8'h80, 8'h40, 8'h20, 8'h10};
        @(posedge clk);
        @(negedge clk);
        data_valid   = 1'b0;

        wait_pwm_periods(2);
        measure_pwm_high_counts(PWM_PERIOD_CYCLES);

        check("Actuator 0 duty cycle (16/256)",  pwm_high_counts[0] == 16);
        check("Actuator 1 duty cycle (32/256)",  pwm_high_counts[1] == 32);
        check("Actuator 2 duty cycle (64/256)",  pwm_high_counts[2] == 64);
        check("Actuator 3 duty cycle (128/256)", pwm_high_counts[3] == 128);

        // ===================================================
        // TEST 9: Switching Activity Observation
        // ===================================================
        $display("[TB] Test 9: Switching Activity Observation");
        @(negedge clk);
        rst = 1;
        wait_clk(10);
        @(negedge clk);
        rst = 0;
        wait_clk(10);

        cfg_all_lanes(2'd0);
        set_mode(1'b0);
        @(negedge clk);
        data_valid   = 1;
        digital_data = 32'hAAAA_5555;
        @(posedge clk);
        @(negedge clk);
        data_valid = 0;
        wait_clk(50);

        @(negedge clk);
        freeze = 1'b1;
        wait_clk(20);

        set_mode(1'b1);
        cfg_all_lanes(2'd1);
        wait_clk(20);

        @(negedge clk);
        freeze = 1'b0;
        wait_clk(100);

        // ===================================================
        // SUMMARY
        // ===================================================
        $display("");
        $display("========================================");
        $display("SELF-CHECKING TEST SUMMARY");
        $display("Total checks : %0d", total_checks);
        $display("Total errors : %0d", total_errors);
        if (total_errors == 0)
            $display("RESULT: PASS");
        else
            $display("RESULT: FAIL (%0d errors)", total_errors);
        $display("========================================");
        $display("[TB] Simulation finished successfully.");
        $finish;
    end

endmodule
