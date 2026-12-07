`timescale 1ns/1ps

module tb_control_capture;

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

    wire [15:0] sensor_sel;
    wire [3:0] pwm_out;

    integer trace_fd;
    reg [15:0] last_sensor_sel;
    reg last_mode;
    reg mode_state;
    reg [1023:0] trace_path;

    asic #(
        .PRESCALE_DIV (1)
    ) dut (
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

    initial begin
        clk = 1'b0;
        forever #25 clk = ~clk; // 20 MHz crystal clock
    end

    task write_control_row;
        begin
            $fwrite(trace_fd, "%0.12e,%0d,%04h\n",
                    $realtime * 1.0e-9, mode_state, sensor_sel);
        end
    endtask

    task set_mode;
        input next_mode;
        begin
            @(posedge clk);
            mode_in = next_mode;
            mode_wr = 1'b1;
            @(posedge clk);
            mode_wr = 1'b0;
            mode_state = next_mode;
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
        if (!$value$plusargs("TRACE_FILE=%s", trace_path)) begin
            trace_path = "../control_trace.csv";
        end
        trace_fd = $fopen(trace_path, "w");
        if (trace_fd == 0)
            trace_fd = $fopen("01_control_capture/control_trace.csv", "w");
        if (trace_fd == 0)
            trace_fd = $fopen("mixed_signal/01_control_capture/control_trace.csv", "w");
        if (trace_fd == 0) begin
            $display("ERROR: cannot open control_trace.csv (%0s)", trace_path);
            $finish;
        end

        $fwrite(trace_fd, "time_s,mode,sensor_sel_hex\n");

        rst = 1'b1;
        cfg_wr = 1'b0;
        lane_sel = 2'd0;
        f_sel = 2'd0;
        mode_wr = 1'b0;
        mode_in = 1'b0;
        mode_state = 1'b0;
        data_valid = 1'b0;
        digital_data = 32'd0;
        freeze = 1'b0;
        last_sensor_sel = 16'hffff;
        last_mode = 1'b1;

        #100;
        rst = 1'b0;
        #100;

        set_lane_frequency(2'd0, 2'd3);
        set_lane_frequency(2'd1, 2'd3);
        set_lane_frequency(2'd2, 2'd3);
        set_lane_frequency(2'd3, 2'd3);

        set_mode(1'b0);
        #100000;

        set_mode(1'b1);
        #100000;

        write_control_row();
        $fclose(trace_fd);
        $display("[INFO] tb_control_capture simulation completed successfully.");
        $finish;
    end

    always @(posedge clk) begin
        if (!rst) begin
            if ((sensor_sel !== last_sensor_sel) || (mode_state !== last_mode)) begin
                write_control_row();
                last_sensor_sel <= sensor_sel;
                last_mode <= mode_state;
            end
        end
    end

endmodule
