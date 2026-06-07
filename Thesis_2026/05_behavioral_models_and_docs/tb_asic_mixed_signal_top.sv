`timescale 1ns/1ps

module tb_asic_mixed_signal_top;

    logic         clk;
    logic         rst;
    logic         cfg_wr;
    logic [1:0]   lane_sel;
    logic [1:0]   f_sel;
    logic         mode_wr;
    logic         mode_in;
    logic         data_valid;
    logic         freeze;
    real          analog_in[15:0];

    wire [15:0]   sensor_sel;
    wire [3:0]    pwm_out;
    real          out_u2;
    real          out_u1;
    real          pressure_out_u2;
    real          pressure_out_u1;
    real          temperature_out_u2;
    real          temperature_out_u1;
    wire          analog_valid;
    wire [3:0]    analog_channel;
    wire [11:0]   pressure_adc_u2_code;
    wire [11:0]   pressure_adc_u1_code;
    wire [11:0]   temperature_adc_u2_code;
    wire [11:0]   temperature_adc_u1_code;
    wire [47:0]   adc_data_full;
    wire [31:0]   analog_data;
    logic [47:0]  last_adc_data_full;
    logic [31:0]  last_analog_data;
    int           display_count;
    string        sensor_data_file[16];
    int           sensor_data_fd[16];
    int           sensor_row;
    int           scan_count;
    int           all_sensor_files_open;
    real          sensor_time;
    real          sensor_value;
    localparam int SENSOR_SAMPLE_DELAY_NS = 3175; // 200 us / 63 samples
    // Instantiate the mixed-signal top-level wrapper
    asic_mixed_signal_top dut (
        .clk            (clk),
        .rst            (rst),
        .cfg_wr         (cfg_wr),
        .lane_sel       (lane_sel),
        .f_sel          (f_sel),
        .mode_wr        (mode_wr),
        .mode_in        (mode_in),
        .data_valid     (data_valid),
        .freeze         (freeze),
        .analog_in      (analog_in),
        .sensor_sel     (sensor_sel),
        .pwm_out        (pwm_out),
        .out_u2         (out_u2),
        .out_u1         (out_u1),
        .pressure_out_u2     (pressure_out_u2),
        .pressure_out_u1     (pressure_out_u1),
        .temperature_out_u2  (temperature_out_u2),
        .temperature_out_u1  (temperature_out_u1),
        .analog_valid   (analog_valid),
        .analog_channel (analog_channel),
        .pressure_adc_u2_code    (pressure_adc_u2_code),
        .pressure_adc_u1_code    (pressure_adc_u1_code),
        .temperature_adc_u2_code (temperature_adc_u2_code),
        .temperature_adc_u1_code (temperature_adc_u1_code),
        .adc_data_full  (adc_data_full),
        .analog_data    (analog_data)
    );

    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst = 1'b1;
        cfg_wr = 1'b0;
        lane_sel = 2'd0;
        f_sel = 2'd0;
        mode_wr = 1'b0;
        mode_in = 1'b0;
        data_valid = 1'b0;
        freeze = 1'b0;
        last_adc_data_full = 48'd0;
        last_analog_data = 32'd0;
        display_count = 0;

        sensor_data_file[0]  = "C:/Users/palla/OneDrive/Desktop/Thesis/sensor data/p1.txt";
        sensor_data_file[1]  = "C:/Users/palla/OneDrive/Desktop/Thesis/sensor data/p2.txt";
        sensor_data_file[2]  = "C:/Users/palla/OneDrive/Desktop/Thesis/sensor data/p3.txt";
        sensor_data_file[3]  = "C:/Users/palla/OneDrive/Desktop/Thesis/sensor data/p4.txt";
        sensor_data_file[4]  = "C:/Users/palla/OneDrive/Desktop/Thesis/sensor data/p5.txt";
        sensor_data_file[5]  = "C:/Users/palla/OneDrive/Desktop/Thesis/sensor data/p6.txt";
        sensor_data_file[6]  = "C:/Users/palla/OneDrive/Desktop/Thesis/sensor data/p7.txt";
        sensor_data_file[7]  = "C:/Users/palla/OneDrive/Desktop/Thesis/sensor data/p8.txt";
        sensor_data_file[8]  = "C:/Users/palla/OneDrive/Desktop/Thesis/sensor data/t1.txt";
        sensor_data_file[9]  = "C:/Users/palla/OneDrive/Desktop/Thesis/sensor data/t2.txt";
        sensor_data_file[10] = "C:/Users/palla/OneDrive/Desktop/Thesis/sensor data/t3.txt";
        sensor_data_file[11] = "C:/Users/palla/OneDrive/Desktop/Thesis/sensor data/t4.txt";
        sensor_data_file[12] = "C:/Users/palla/OneDrive/Desktop/Thesis/sensor data/t5.txt";
        sensor_data_file[13] = "C:/Users/palla/OneDrive/Desktop/Thesis/sensor data/t6.txt";
        sensor_data_file[14] = "C:/Users/palla/OneDrive/Desktop/Thesis/sensor data/t7.txt";
        sensor_data_file[15] = "C:/Users/palla/OneDrive/Desktop/Thesis/sensor data/t8.txt";

        all_sensor_files_open = 1;
        for (int i = 0; i < 16; i = i + 1) begin
            analog_in[i] = 0.0;
            sensor_data_fd[i] = $fopen(sensor_data_file[i], "r");
            if (sensor_data_fd[i] == 0)
                all_sensor_files_open = 0;
        end

        #100;
        rst = 1'b0;
        #100;

        // Set mode to 0 (4x4)
        mode_in = 1'b0;
        mode_wr = 1'b1;
        #10;
        mode_wr = 1'b0;

        // Drive frequency selection and lane group
        cfg_wr = 1'b1;
        lane_sel = 2'd1;
        f_sel = 2'd2;
        #10;
        cfg_wr = 1'b0;

        if (!all_sensor_files_open) begin
            $display("WARNING: sensor data files not found. Using default analog patterns.");
            analog_in[0]  = 0.5;
            analog_in[1]  = 1.0;
            analog_in[2]  = 1.5;
            analog_in[3]  = 2.0;
            analog_in[4]  = 0.8;
            analog_in[5]  = 1.2;
            analog_in[6]  = 1.6;
            analog_in[7]  = 2.4;
            analog_in[8]  = 0.9;
            analog_in[9]  = 1.1;
            analog_in[10] = 1.7;
            analog_in[11] = 2.1;
            analog_in[12] = 0.6;
            analog_in[13] = 1.3;
            analog_in[14] = 1.9;
            analog_in[15] = 2.7;
            #(SENSOR_SAMPLE_DELAY_NS);
            for (int i = 0; i < 16; i = i + 1) begin
                if (sensor_data_fd[i] != 0)
                    $fclose(sensor_data_fd[i]);
            end
        end else begin
            sensor_row = 0;
            while (!$feof(sensor_data_fd[0]) && sensor_row < 64) begin
                for (int i = 0; i < 16; i = i + 1) begin
                    scan_count = $fscanf(sensor_data_fd[i], "%f %f", sensor_time, sensor_value);
                    if (scan_count == 2)
                        analog_in[i] = sensor_value;
                end
                #(SENSOR_SAMPLE_DELAY_NS);
                sensor_row = sensor_row + 1;
            end
            for (int i = 0; i < 16; i = i + 1) begin
                if (sensor_data_fd[i] != 0)
                    $fclose(sensor_data_fd[i]);
            end
        end

        // The analog block now drives analog_data into the ASIC digital input path.
        data_valid = 1'b0;
        #20;

        // Freeze the system briefly
        #100;
        freeze = 1'b1;
        #50;
        freeze = 1'b0;

        // Switch to mode 1 (2x8)
        mode_in = 1'b1;
        mode_wr = 1'b1;
        #10;
        mode_wr = 1'b0;
        last_adc_data_full = 48'd0;
        last_analog_data = 32'd0;
        display_count = 0;

        all_sensor_files_open = 1;
        for (int i = 0; i < 16; i = i + 1) begin
            sensor_data_fd[i] = $fopen(sensor_data_file[i], "r");
            if (sensor_data_fd[i] == 0)
                all_sensor_files_open = 0;
        end

        if (all_sensor_files_open) begin
            sensor_row = 0;
            while (!$feof(sensor_data_fd[0]) && sensor_row < 64) begin
                for (int i = 0; i < 16; i = i + 1) begin
                    scan_count = $fscanf(sensor_data_fd[i], "%f %f", sensor_time, sensor_value);
                    if (scan_count == 2)
                        analog_in[i] = sensor_value;
                end
                #(SENSOR_SAMPLE_DELAY_NS);
                sensor_row = sensor_row + 1;
            end
        end

        for (int i = 0; i < 16; i = i + 1) begin
            if (sensor_data_fd[i] != 0)
                $fclose(sensor_data_fd[i]);
        end

        $finish;
    end

    initial begin
        $dumpfile("tb_asic_mixed_signal_top.vcd");
        $dumpvars(0, tb_asic_mixed_signal_top);
    end

    always @(posedge clk) begin
        if (analog_valid &&
            ((adc_data_full != last_adc_data_full) || (analog_data != last_analog_data)) &&
            (display_count < 120)) begin
            $display("%0t | mode=%0b sensor_sel=%b ch=%0d | P_U2=%f P_U1=%f T_U2=%f T_U1=%f | ADC P=%03h/%03h T=%03h/%03h | full=0x%012h packed=0x%08h",
                     $time, mode_in, sensor_sel, analog_channel,
                     pressure_out_u2, pressure_out_u1,
                     temperature_out_u2, temperature_out_u1,
                     pressure_adc_u2_code, pressure_adc_u1_code,
                     temperature_adc_u2_code, temperature_adc_u1_code,
                     adc_data_full, analog_data);
            last_adc_data_full <= adc_data_full;
            last_analog_data <= analog_data;
            display_count <= display_count + 1;
        end
    end

endmodule
