`timescale 1ns/1ps

module tb_asic_behavioral_afe;
    localparam integer SAMPLE_COUNT = 200;
    localparam integer MODE_SWITCH_SAMPLE = SAMPLE_COUNT / 2;
    localparam integer SAMPLE_PERIOD_CYCLES = 20;
    localparam integer VDD_DIGITAL_MV = 1800;
    localparam integer VDDA_MV = 3300;
    localparam integer VSSA_MV = 0;

    logic clk = 1'b0;
    logic rst;
    logic cfg_wr;
    logic [1:0] lane_sel;
    logic [1:0] f_sel;
    logic mode_wr;
    logic mode_in;
    logic freeze;
    logic sample_strobe;
    logic [95:0] pressure_sensor_mv;
    logic [95:0] temperature_sensor_mv;

    wire [15:0] sensor_sel;
    wire [3:0] pwm_out;
    wire data_valid;
    wire [31:0] digital_data;

    integer i;
    integer mode0_samples;
    integer mode1_samples;
    integer mode0_u1_active_samples;
    integer mode1_u1_isolated_samples;
    integer mode1_u2_active_samples;
    integer pwm_active_cycles;
    integer output_fd;

    always #25 clk = ~clk;

    always @(posedge clk) begin
        if (!rst && (|pwm_out))
            pwm_active_cycles = pwm_active_cycles + 1;
    end

    asic #(
        .PRESCALE_DIV(1)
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

    afe_adc_behavioral_model #(
        .VDD_DIGITAL_MV(VDD_DIGITAL_MV),
        .VDDA_MV(VDDA_MV),
        .VSSA_MV(VSSA_MV)
    ) afe_model (
        .clk                 (clk),
        .rst                 (rst),
        .mode                (dut.mode_out_w),
        .sensor_sel          (sensor_sel),
        .sample_strobe       (sample_strobe),
        .pressure_sensor_mv  (pressure_sensor_mv),
        .temperature_sensor_mv(temperature_sensor_mv),
        .data_valid          (data_valid),
        .digital_data        (digital_data)
    );

    task automatic configure_lane(input logic [1:0] lane, input logic [1:0] frequency);
        begin
            @(negedge clk);
            lane_sel = lane;
            f_sel = frequency;
            cfg_wr = 1'b1;
            @(negedge clk);
            cfg_wr = 1'b0;
        end
    endtask

    task automatic set_mode(input logic next_mode);
        begin
            @(negedge clk);
            mode_in = next_mode;
            mode_wr = 1'b1;
            @(negedge clk);
            mode_wr = 1'b0;
            @(negedge clk);
        end
    endtask

    initial begin
        rst = 1'b1;
        cfg_wr = 1'b0;
        lane_sel = 2'd0;
        f_sel = 2'd0;
        mode_wr = 1'b0;
        mode_in = 1'b0;
        freeze = 1'b0;
        sample_strobe = 1'b0;
        pressure_sensor_mv = '0;
        temperature_sensor_mv = '0;
        mode0_samples = 0;
        mode1_samples = 0;
        mode0_u1_active_samples = 0;
        mode1_u1_isolated_samples = 0;
        mode1_u2_active_samples = 0;
        pwm_active_cycles = 0;

        pressure_sensor_mv[0*12 +: 12] = 12'd400;
        pressure_sensor_mv[1*12 +: 12] = 12'd600;
        pressure_sensor_mv[2*12 +: 12] = 12'd800;
        pressure_sensor_mv[3*12 +: 12] = 12'd1000;
        pressure_sensor_mv[4*12 +: 12] = 12'd500;
        pressure_sensor_mv[5*12 +: 12] = 12'd700;
        pressure_sensor_mv[6*12 +: 12] = 12'd900;
        pressure_sensor_mv[7*12 +: 12] = 12'd1100;

        temperature_sensor_mv[0*12 +: 12] = 12'd160;
        temperature_sensor_mv[1*12 +: 12] = 12'd200;
        temperature_sensor_mv[2*12 +: 12] = 12'd250;
        temperature_sensor_mv[3*12 +: 12] = 12'd320;
        temperature_sensor_mv[4*12 +: 12] = 12'd180;
        temperature_sensor_mv[5*12 +: 12] = 12'd220;
        temperature_sensor_mv[6*12 +: 12] = 12'd280;
        temperature_sensor_mv[7*12 +: 12] = 12'd360;

        output_fd = $fopen("../behavioral_pwm.csv", "w");
        if (output_fd == 0)
            $fatal(1, "Could not create ../behavioral_pwm.csv");
        $fwrite(output_fd, "sample,mode,sensor_sel,digital_data,pwm_out\n");

        $display("[INFO] Behavioral power rails: VDD=%0dmV, VDDA=%0dmV, VSSA=%0dmV",
                 VDD_DIGITAL_MV, VDDA_MV, VSSA_MV);
        repeat (4) @(negedge clk);
        rst = 1'b0;

        configure_lane(2'd0, 2'd3);
        configure_lane(2'd1, 2'd3);
        configure_lane(2'd2, 2'd3);
        configure_lane(2'd3, 2'd3);
        set_mode(1'b0);

        for (i = 0; i < SAMPLE_COUNT; i = i + 1) begin
            if (i == MODE_SWITCH_SAMPLE)
                set_mode(1'b1);

            @(negedge clk);
            sample_strobe = 1'b1;
            @(posedge clk);
            #1;
            if (!data_valid)
                $fatal(1, "Behavioral AFE failed to assert data_valid at sample %0d", i);
            if ((^digital_data) === 1'bx)
                $fatal(1, "Behavioral AFE produced unknown data at sample %0d", i);

            if (mode_in == 1'b0) begin
                mode0_samples = mode0_samples + 1;
                if ((digital_data[15:8] != 8'd0) && (digital_data[31:24] != 8'd0))
                    mode0_u1_active_samples = mode0_u1_active_samples + 1;
            end else begin
                mode1_samples = mode1_samples + 1;
                if ((digital_data[7:0] != 8'd0) || (digital_data[23:16] != 8'd0))
                    mode1_u2_active_samples = mode1_u2_active_samples + 1;
                if ((digital_data[15:8] == 8'd0) && (digital_data[31:24] == 8'd0))
                    mode1_u1_isolated_samples = mode1_u1_isolated_samples + 1;
                else
                    $fatal(1, "U1 channels were not isolated in mode 1 at sample %0d", i);
            end

            $fwrite(output_fd, "%0d,%0d,%04h,%08h,%04b\n",
                    i, mode_in, sensor_sel, digital_data, pwm_out);
            @(negedge clk);
            sample_strobe = 1'b0;
            repeat (SAMPLE_PERIOD_CYCLES - 1) @(negedge clk);
        end

        repeat (200) @(posedge clk);
        $fclose(output_fd);

        if (mode0_samples != MODE_SWITCH_SAMPLE)
            $fatal(1, "Expected %0d mode 0 samples, observed %0d",
                   MODE_SWITCH_SAMPLE, mode0_samples);
        if (mode1_samples != SAMPLE_COUNT - MODE_SWITCH_SAMPLE)
            $fatal(1, "Expected %0d mode 1 samples, observed %0d",
                   SAMPLE_COUNT - MODE_SWITCH_SAMPLE, mode1_samples);
        if (mode0_u1_active_samples == 0)
            $fatal(1, "Mode 0 never produced an active U1 ADC sample");
        if (mode1_u1_isolated_samples != mode1_samples)
            $fatal(1, "Mode 1 U1 isolation check failed");
        if (mode1_u2_active_samples != mode1_samples)
            $fatal(1, "Mode 1 U2 channels were not active for every sample");
        if (pwm_active_cycles == 0)
            $fatal(1, "ASIC PWM outputs did not respond to behavioral ADC data");

        $display("[PASS] Behavioral AFE supplied %0d samples to the RTL.", SAMPLE_COUNT);
        $display("[PASS] Mode 0 U1 active samples: %0d", mode0_u1_active_samples);
        $display("[PASS] Mode 1 U1 isolated samples: %0d/%0d",
                 mode1_u1_isolated_samples, mode1_samples);
        $display("[PASS] Mode 1 U2 active samples: %0d/%0d",
                 mode1_u2_active_samples, mode1_samples);
        $display("[PASS] ASIC PWM was active for %0d clock cycles.", pwm_active_cycles);
        $display("[PASS] Behavioral RTL/AFE simulation complete; see ../behavioral_pwm.csv");
        $finish;
    end
endmodule
