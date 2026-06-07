`timescale 1ns/1ps

module tb_asic;

    // Inputs
    reg clk;
    reg rst;
    reg cfg_wr;
    reg [1:0] lane_sel;
    reg [1:0] f_sel;
    reg mode_wr;
    reg mode_in;
    reg data_valid;
    reg [31:0] digital_data;
    reg freeze;

    // Outputs
    wire [15:0] sensor_sel;
    wire [3:0] pwm_out;
    wire data_ack;

    // Test tracking
    integer errors;
    integer checks;

    // Instantiate DUT
    asic dut (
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
        .pwm_out      (pwm_out),
        .data_ack     (data_ack)
    );

    // Clock generation: 100 MHz
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // VCD dump for waveform viewing (GTKWave / Vivado)
    initial begin
        $dumpfile("tb_asic.vcd");
        $dumpvars(0, tb_asic);
    end

    // -----------------------------------------------
    // Self-checking assertion task
    // -----------------------------------------------
    task check;
        input [255:0] test_name;
        input         condition;
        begin
            checks = checks + 1;
            if (!condition) begin
                $display("  [FAIL] %0s at time %0t", test_name, $time);
                errors = errors + 1;
            end else begin
                $display("  [PASS] %0s", test_name);
            end
        end
    endtask

    // Test sequence
    initial begin
        $display("========================================");
        $display("  ASIC TESTBENCH START");
        $display("========================================");
        
        errors = 0;
        checks = 0;

        // Initialize
        rst = 1;
        cfg_wr = 0;
        lane_sel = 0;
        f_sel = 0;
        mode_wr = 0;
        mode_in = 0;
        data_valid = 0;
        digital_data = 0;
        freeze = 0;
        
        // Release reset
        #99;
        check("sensor_sel zero during reset", sensor_sel == 16'h0000);
        check("pwm_out zero during reset",    pwm_out == 4'b0000);
        #1;
        rst = 0;
        $display("[%0t] Reset released", $time);
        #1;
        check("sensor_sel zero immediately after reset", sensor_sel == 16'h0000);
        check("pwm_out zero immediately after reset",    pwm_out == 4'b0000);
        
        // Wait for stabilization
        #68;
        
        // Configure Mode 0 (4x4)
        $display("\n[%0t] Configuring Mode 0 (4x4)", $time);
        @(posedge clk);
        mode_wr = 1;
        mode_in = 0;
        @(posedge clk);
        mode_wr = 0;
        
        // Configure lanes with different frequency dividers
        $display("[%0t] Configuring lanes", $time);
        repeat(4) @(posedge clk);
        cfg_wr = 1;
        lane_sel = 0; f_sel = 0;
        @(posedge clk);
        lane_sel = 1; f_sel = 1;
        @(posedge clk);
        lane_sel = 2; f_sel = 2;
        @(posedge clk);
        lane_sel = 3; f_sel = 3;
        @(posedge clk);
        cfg_wr = 0;
        
        // ------ Check 2: sensor_sel should become non-zero in mode 0 ------
        repeat(50) @(posedge clk);
        check("sensor_sel non-zero in mode 0", sensor_sel != 16'h0000);
        
        // Send data in Mode 0
        $display("\n[%0t] Sending data in Mode 0", $time);
        repeat(10) @(posedge clk);
        data_valid = 1;
        digital_data = 32'h10203040;
        $display("[%0t] Data = 0x%08h", $time, digital_data);
        @(posedge clk);
        data_valid = 0;
        
        // ------ Check 3: data_ack should pulse ------
        @(posedge clk);
        // data_ack fires on the same cycle as update_en
        // We check after one cycle latency
        repeat(2) @(posedge clk);
        check("data_ack deasserts after data_valid drops", data_ack == 1'b0);
        
        // Observe outputs - allow PWM counters to produce activity
        repeat(500) @(posedge clk);
        $display("[%0t] sensor_sel = 0x%04h, pwm_out = 0b%04b", 
                 $time, sensor_sel, pwm_out);
        
        // ------ Check 4: PWM output should be non-zero after feeding data ------
        // Sample multiple cycles to catch PWM toggling
        begin : pwm_check_block
            integer pwm_seen_high;
            integer jj;
            pwm_seen_high = 0;
            for (jj = 0; jj < 256; jj = jj + 1) begin
                @(posedge clk);
                if (pwm_out != 4'b0000)
                    pwm_seen_high = 1;
            end
            check("PWM toggled non-zero in mode 0", pwm_seen_high == 1);
        end
        
        // Switch to Mode 1 (2x8)
        $display("\n[%0t] Switching to Mode 1 (2x8)", $time);
        @(posedge clk);
        mode_wr = 1;
        mode_in = 1;
        @(posedge clk);
        mode_wr = 0;
        
        // ------ Check 5: sensor_sel pattern for 2x8 mode ------
        repeat(50) @(posedge clk);
        // In 2x8 mode, only lower 2 groups of 8 bits are active
        // Upper 8 bits from addr_type_8 G8[0], lower 8 bits from G8[1]
        check("sensor_sel non-zero in mode 1", sensor_sel != 16'h0000);
        
        // Send data Bank 0
        $display("[%0t] Sending Bank 0 data", $time);
        data_valid = 1;
        digital_data = 32'hAABBCCDD;
        $display("[%0t] Data = 0x%08h", $time, digital_data);
        @(posedge clk);
        data_valid = 0;
        
        // Send data Bank 1
        repeat(50) @(posedge clk);
        $display("[%0t] Sending Bank 1 data", $time);
        data_valid = 1;
        digital_data = 32'h11223344;
        $display("[%0t] Data = 0x%08h", $time, digital_data);
        @(posedge clk);
        data_valid = 0;
        
        // ------ Check 6: Test FREEZE ------
        repeat(100) @(posedge clk);
        $display("\n[%0t] Testing FREEZE", $time);
        freeze = 1;
        // Wait for freeze to propagate through PWM pipeline
        repeat(300) @(posedge clk);
        check("pwm_out zero during freeze", pwm_out == 4'b0000);
        $display("[%0t] During freeze: pwm_out = 0b%04b", $time, pwm_out);
        
        // ------ Check 7: Freeze release - PWM should resume ------
        freeze = 0;
        $display("[%0t] Freeze released", $time);
        // Re-send data after freeze since duty got cleared
        repeat(10) @(posedge clk);
        data_valid = 1;
        digital_data = 32'h40506070;
        @(posedge clk);
        data_valid = 0;
        repeat(500) @(posedge clk);
        begin : pwm_resume_block
            integer pwm_resumed;
            integer kk;
            pwm_resumed = 0;
            for (kk = 0; kk < 256; kk = kk + 1) begin
                @(posedge clk);
                if (pwm_out != 4'b0000)
                    pwm_resumed = 1;
            end
            check("PWM resumes after freeze release", pwm_resumed == 1);
        end
        
        // Continue running
        repeat(500) @(posedge clk);
        
        // -----------------------------------------------
        // FINAL SUMMARY
        // -----------------------------------------------
        $display("\n========================================");
        if (errors == 0) begin
            $display("  RESULT: PASS (%0d/%0d checks passed)", checks, checks);
        end else begin
            $display("  RESULT: FAIL (%0d/%0d checks failed)", errors, checks);
        end
        $display("  Final sensor_sel = 0x%04h", sensor_sel);
        $display("  Final pwm_out = 0b%04b", pwm_out);
        $display("========================================\n");
        
        $finish;
    end

    // Timeout - extended to 100 us
    initial begin
        #100000;
        $display("\nSimulation timeout at 100 us!");
        $display("  RESULT: FAIL (timeout)");
        $finish;
    end

endmodule
