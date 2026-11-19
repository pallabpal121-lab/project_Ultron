`timescale 1ns/1ps

module tb_pwm_from_adc;

    localparam integer SAMPLE_COUNT = 200;
    localparam integer SAMPLE_PERIOD_CYCLES = 100; // 100 cycles at 100 MHz = 1 us

    reg clk;
    reg clk_pwm;
    reg rst;
    reg cfg_wr;
    reg [1:0] lane_sel;
    reg [1:0] f_sel;
    reg mode_wr;
    reg mode_in;
    reg data_valid;
    reg [31:0] digital_data;
    reg freeze;

    wire [15:0] sensor_sel;
    wire [3:0] pwm_out;

    reg [31:0] adc_mem [0:SAMPLE_COUNT-1];
    integer pwm_fd;
    integer i;

    asic dut (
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

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        clk_pwm = 1'b0;
        forever #50 clk_pwm = ~clk_pwm;
    end

    task set_mode;
        input next_mode;
        begin
            @(posedge clk);
            mode_in = next_mode;
            mode_wr = 1'b1;
            @(posedge clk);
            mode_wr = 1'b0;
        end
    endtask

    task set_lane_frequency;
        input [1:0] lane;
        input [1:0] freq_sel;
        begin
            @(posedge clk);
            cfg_wr = 1'b1;
            lane_sel = lane;
            f_sel = freq_sel;
            @(posedge clk);
            cfg_wr = 1'b0;
        end
    endtask

    initial begin
        $readmemh("mixed_signal/generated/adc/adc_samples.mem", adc_mem);
        if (adc_mem[0] === 32'hx)
            $readmemh("../generated/adc/adc_samples.mem", adc_mem);
        if (adc_mem[0] === 32'hx)
            $readmemh("generated/adc/adc_samples.mem", adc_mem);

        pwm_fd = $fopen("mixed_signal/generated/reports/pwm_output.csv", "w");
        if (pwm_fd == 0)
            pwm_fd = $fopen("../generated/reports/pwm_output.csv", "w");
        if (pwm_fd == 0)
            pwm_fd = $fopen("generated/reports/pwm_output.csv", "w");
        if (pwm_fd == 0) begin
            $display("ERROR: cannot open pwm_output.csv");
            $finish;
        end
        $fwrite(pwm_fd, "time_s,sample_index,mode,digital_data_hex,sensor_sel_hex,pwm_out\n");

        rst = 1'b1;
        cfg_wr = 1'b0;
        lane_sel = 2'd0;
        f_sel = 2'd0;
        mode_wr = 1'b0;
        mode_in = 1'b0;
        data_valid = 1'b0;
        digital_data = 32'd0;
        freeze = 1'b0;

        #100;
        rst = 1'b0;
        #100;

        set_lane_frequency(2'd0, 2'd3);
        set_lane_frequency(2'd1, 2'd3);
        set_lane_frequency(2'd2, 2'd3);
        set_lane_frequency(2'd3, 2'd3);
        set_mode(1'b0);

        for (i = 0; i < SAMPLE_COUNT; i = i + 1) begin
            if (i == SAMPLE_COUNT/2)
                set_mode(1'b1);

            @(posedge clk);
            digital_data = adc_mem[i];
            data_valid = 1'b1;
            @(posedge clk);
            data_valid = 1'b0;

            $fwrite(pwm_fd, "%0.12e,%0d,%0d,%08h,%04h,%04b\n",
                    $realtime * 1.0e-9, i, mode_in, digital_data, sensor_sel, pwm_out);

            repeat (SAMPLE_PERIOD_CYCLES-2) @(posedge clk);
        end

        repeat (200) @(posedge clk);
        $fclose(pwm_fd);
        $display("[INFO] tb_pwm_from_adc simulation completed successfully.");
        $finish;
    end

endmodule
