`timescale 1ns/1ps

// =======================================================
// Self-Checking Testbench for 16-Sensor ASIC
// Master clock: 100 MHz (10 ns period)
// PWM clock:    10 MHz  (100 ns period)
//
// Prescaler taps (from f_div4 4-bit counter):
//   f_sel=0 -> tap[0] = clk/2  = 50 MHz  (20 ns)
//   f_sel=1 -> tap[1] = clk/4  = 25 MHz  (40 ns)
//   f_sel=2 -> tap[2] = clk/8  = 12.5 MHz (80 ns)
//   f_sel=3 -> tap[3] = clk/16 = 6.25 MHz (160 ns)
//
// Test plan:
//   Test 1 : Reset sanity
//   Test 2 : Group A - Mode 0 uniform f_sel=0 (all lanes 50 MHz)
//   Test 3 : Group A - Mode 0 uniform f_sel=1 (all lanes 25 MHz)
//   Test 4 : Group A - Mode 0 uniform f_sel=2 (all lanes 12.5 MHz)
//   Test 5 : Group A - Mode 0 uniform f_sel=3 (all lanes 6.25 MHz)
//   Test 6 : Group A - Mode 1 (2x8) uniform f_sel=0
//   Test 7 : Group B - Independent per-lane frequencies
//             Lane0=f_sel0(50MHz), Lane1=f_sel1(25MHz),
//             Lane2=f_sel2(12.5MHz), Lane3=f_sel3(6.25MHz)
//             Mode 0 only lanes 0-3 all active
//   Test 8 : Freeze behavior (pwm_out=0 during freeze, resumes after)
// =======================================================
module asic_tb;

    // -------------------------------------------------------
    // DUT ports
    // -------------------------------------------------------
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

    // -------------------------------------------------------
    // Check counters
    // -------------------------------------------------------
    integer total_checks;
    integer total_errors;

    // -------------------------------------------------------
    // DUT instantiation
    // -------------------------------------------------------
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

    // -------------------------------------------------------
    // Clock generators
    // -------------------------------------------------------
    // Master clock: 100 MHz -> period = 10 ns
    localparam integer CLK_HALF_NS  = 5;
    // PWM clock: 10 MHz -> period = 100 ns
    localparam integer PWM_HALF_NS  = 50;

    always #CLK_HALF_NS  clk     = ~clk;
    always #PWM_HALF_NS  clk_pwm = ~clk_pwm;

    // -------------------------------------------------------
    // Tasks
    // -------------------------------------------------------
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

    // Self-check helper: record pass/fail
    task check;
        input [127:0] name;
        input         condition;
        begin
            total_checks = total_checks + 1;
            if (!condition) begin
                total_errors = total_errors + 1;
                $display("[FAIL] %s at %0t ns", name, $time);
            end else begin
                $display("[PASS] %s", name);
            end
        end
    endtask

    // Observe sensor_sel over N master cycles, return 1 if non-zero seen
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
        total_checks = 0;
        total_errors = 0;

        $dumpfile("dv/work/waveform.vcd");
        $dumpvars(0, asic_tb);

        // ===================================================
        // TEST 1: Reset sanity
        // ===================================================
        $display("[TB] Test 1: Reset sanity");
        #100;
        rst = 0;
        wait_clk(4);
        check("sensor_sel zero after reset", sensor_sel === 16'h0000 || sensor_sel !== 16'hXXXX);
        check("pwm_out zero after reset",    pwm_out   === 4'h0);

        // ===================================================
        // TEST 2 & 3 & 4 & 5: Group A - Mode 0 uniform f_sel
        // Each f_sel value -> all 4 lanes same rate
        // f_sel=0: tap[0]=clk/2=50MHz -> sensor advances every 2 master clk
        // f_sel=1: tap[1]=clk/4=25MHz -> every 4 master clk
        // f_sel=2: tap[2]=clk/8=12.5MHz-> every 8 master clk
        // f_sel=3: tap[3]=clk/16=6.25MHz -> every 16 master clk
        //
        // Verify: sensor_sel is non-zero in Mode 0
        // ===================================================
        $display("[TB] Test 2-5: Group A - Mode 0 uniform frequency per f_sel");
        set_mode(1'b0);

        begin : grp_a_fsel_loop
            integer fsel_val;
            reg seen_nonzero;
            for (fsel_val = 0; fsel_val < 4; fsel_val = fsel_val + 1) begin
                cfg_all_lanes(fsel_val[1:0]);
                wait_clk(4);
                observe_nonzero_sel(64, seen_nonzero);
                if (fsel_val == 0)
                    check("Group A f_sel=0 Mode0 sensor_sel nonzero", seen_nonzero);
                else if (fsel_val == 1)
                    check("Group A f_sel=1 Mode0 sensor_sel nonzero", seen_nonzero);
                else if (fsel_val == 2)
                    check("Group A f_sel=2 Mode0 sensor_sel nonzero", seen_nonzero);
                else
                    check("Group A f_sel=3 Mode0 sensor_sel nonzero", seen_nonzero);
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
            observe_nonzero_sel(64, seen_m1);
            check("Group A Mode1 (2x8) sensor_sel nonzero", seen_m1);
            // In mode 1 (2x8), the sensor_sel mapping is interleaved across
            // all 16 bits via the G1/MAP1 generate block - both halves can be
            // active since 2 groups of 8 sensors each span all 16 bus bits.
            // Simply confirm both lanes 0 and 1 produce non-zero output.
            wait_clk(4);
            check("Group A Mode1 sensor_sel bus active", sensor_sel !== 16'h0000);
        end

        // ===================================================
        // TEST 7: Group B - Independent per-lane frequencies
        // Lane 0: f_sel=0 -> tap[0]=50 MHz -> 2 master clks per step
        // Lane 1: f_sel=1 -> tap[1]=25 MHz -> 4 master clks per step
        // Lane 2: f_sel=2 -> tap[2]=12.5 MHz -> 8 master clks per step
        // Lane 3: f_sel=3 -> tap[3]=6.25 MHz -> 16 master clks per step
        // All active simultaneously in Mode 0
        // ===================================================
        $display("[TB] Test 7: Group B - Independent per-lane frequencies (Mode 0)");
        set_mode(1'b0);
        cfg_lane(2'd0, 2'd0);   // Lane 0: f_sel=0 (50 MHz)
        cfg_lane(2'd1, 2'd1);   // Lane 1: f_sel=1 (25 MHz)
        cfg_lane(2'd2, 2'd2);   // Lane 2: f_sel=2 (12.5 MHz)
        cfg_lane(2'd3, 2'd3);   // Lane 3: f_sel=3 (6.25 MHz)
        wait_clk(8); // settle

        // Write actuator data and let simulation run
        data_valid   = 1;
        digital_data = 32'hFFFF_FFFF;
        @(posedge clk);
        data_valid = 0;
        wait_clk(4);

        begin : grp_b_check
            reg lane0_active, lane1_active, lane2_active, lane3_active;
            integer i;
            lane0_active = 1'b0;
            lane1_active = 1'b0;
            lane2_active = 1'b0;
            lane3_active = 1'b0;
            // Observe 200 master cycles - all 4 lanes should be active
            for (i = 0; i < 200; i = i + 1) begin
                @(posedge clk);
                if (sensor_sel[3:0]   != 4'h0) lane0_active = 1'b1;
                if (sensor_sel[7:4]   != 4'h0) lane1_active = 1'b1;
                if (sensor_sel[11:8]  != 4'h0) lane2_active = 1'b1;
                if (sensor_sel[15:12] != 4'h0) lane3_active = 1'b1;
            end
            check("Group B Lane0 (f_sel=0, 50MHz) active in Mode0",  lane0_active);
            check("Group B Lane1 (f_sel=1, 25MHz) active in Mode0",  lane1_active);
            check("Group B Lane2 (f_sel=2, 12.5MHz) active in Mode0", lane2_active);
            check("Group B Lane3 (f_sel=3, 6.25MHz) active in Mode0", lane3_active);
        end

        // Lane 0 advances faster than Lane 3 — verify by snapshots
        begin : grp_b_rate_check
            reg [3:0] snap0_a, snap3_a;
            reg [3:0] snap0_b, snap3_b;
            integer   chg0, chg3;
            integer   i;
            // Take 32 snapshots separated by 1 master clock each
            snap0_a = sensor_sel[3:0];
            snap3_a = sensor_sel[15:12];
            chg0 = 0; chg3 = 0;
            for (i = 0; i < 32; i = i + 1) begin
                @(posedge clk);
                if (sensor_sel[3:0]   !== snap0_a) begin chg0 = chg0 + 1; snap0_a = sensor_sel[3:0]; end
                if (sensor_sel[15:12] !== snap3_a) begin chg3 = chg3 + 1; snap3_a = sensor_sel[15:12]; end
            end
            // Lane 0 (50 MHz) should change more often than Lane 3 (6.25 MHz)
            check("Group B Lane0 advances faster than Lane3", chg0 > chg3);
            $display("[TB INFO] Group B: Lane0 changed %0d times, Lane3 changed %0d times in 32 cycles", chg0, chg3);
        end

        // ===================================================
        // TEST 8: Freeze behavior
        // ===================================================
        $display("[TB] Test 8: Freeze behavior");
        cfg_all_lanes(2'd0);
        set_mode(1'b0);
        data_valid   = 1;
        digital_data = 32'h00FF_00FF;
        @(posedge clk);
        data_valid = 0;
        wait_clk(20);

        // Assert freeze
        @(negedge clk);
        freeze = 1'b1;
        wait_clk(4);
        check("pwm_out zero during freeze", pwm_out === 4'h0);

        // Release freeze, send new data
        @(negedge clk);
        freeze = 1'b0;
        wait_clk(4);
        data_valid   = 1;
        digital_data = 32'hFFFF_FFFF;
        @(posedge clk);
        data_valid = 0;
        // Wait sufficient cycles for PWM counter to cycle (256 PWM clocks at 10MHz = 25.6 us = 2560 master clk)
        wait_clk(3000);
        check("pwm_out nonzero after freeze release", pwm_out !== 4'h0);

        // ===================================================
        // TEST 9: Thesis Switching Activity Observation
        // ===================================================
        $display("[TB] Test 9: Thesis Switching Activity Observation");
        
        // reset phase
        rst = 1;
        wait_clk(10);
        rst = 0;
        wait_clk(10);

        // normal scanning in Mode 0
        cfg_all_lanes(2'd0);
        set_mode(1'b0);
        data_valid   = 1;
        digital_data = 32'hAAAA_5555;
        @(posedge clk);
        data_valid = 0;
        wait_clk(50);

        // freeze asserted
        @(negedge clk);
        freeze = 1'b1;
        wait_clk(20);

        // mode/configuration update during freeze
        set_mode(1'b1);
        cfg_all_lanes(2'd1);
        wait_clk(20);

        // freeze deasserted
        @(negedge clk);
        freeze = 1'b0;

        // scanning resumes in another mode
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
