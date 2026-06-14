`timescale 1ns/1ps

module asic_256_tb;
    localparam integer NUM_SENSORS        = 256;
    localparam integer NUM_ACTUATORS      = 16;
    localparam integer NUM_LANES          = 16;
    localparam integer DATA_WIDTH         = 8;
    localparam integer DIGITAL_DATA_WIDTH = NUM_ACTUATORS * DATA_WIDTH;
    localparam integer MAIN_CLK_PERIOD_NS = 50000;
    localparam integer PWM_CLK_PERIOD_NS  = 100;
    localparam integer PWM_PERIOD_CYCLES  = (1 << DATA_WIDTH);

    reg                           clk;
    reg                           clk_pwm;
    reg                           rst;
    reg                           cfg_wr;
    reg  [3:0]                    lane_sel;
    reg  [3:0]                    f_sel;
    reg                           mode_wr;
    reg  [1:0]                    mode_in;
    reg                           data_valid;
    reg  [DIGITAL_DATA_WIDTH-1:0] digital_data;
    reg                           freeze;

    wire [NUM_SENSORS-1:0]        sensor_sel;
    wire [NUM_ACTUATORS-1:0]      pwm_out;

    integer main_clk_cycles;

    integer total_errors;
    integer clock_errors;
    integer reset_errors;
    integer config_errors;
    integer timing_errors;
    integer data_stability_errors;
    integer mode_errors;
    integer freeze_errors;
    integer pwm_errors;
    integer sensor_errors;

    reg [3:0] mode_covered;
    reg [3:0] fsel_covered;
    reg [1:0] freeze_covered;
    reg       pwm_activity_seen;
    reg       sensor_activity_seen;

    reg [3:0] current_fsel_cfg;
    reg [1:0] current_mode_cfg;
    reg [2:0] expected_bank;
    reg [7:0] expected_duty_cycles [0:NUM_ACTUATORS-1];

    reg  [DIGITAL_DATA_WIDTH-1:0] prev_digital_data;
    reg                           prev_data_valid;
    integer                       last_data_valid_cycle;
    reg                           data_interval_armed;
    reg                           protocol_check_active;

    reg  [NUM_SENSORS-1:0]        prev_sensor_sel;
    reg                           prev_freeze_pwm;
    integer                       freeze_pwm_grace_edges;
    reg                           freeze_violation_reported;

    integer                       pwm_high_counts [0:NUM_ACTUATORS-1];

    time last_clk_rise_time;
    time last_clk_pwm_rise_time;
    reg  clk_period_initialized;
    reg  clk_pwm_period_initialized;

    integer idx;
    integer observed_data_interval_cycles;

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

    always begin
        #(MAIN_CLK_PERIOD_NS / 2) clk = ~clk;
    end

    always begin
        #(PWM_CLK_PERIOD_NS / 2) clk_pwm = ~clk_pwm;
    end

    always @(posedge clk or posedge rst) begin
        if (rst)
            main_clk_cycles <= 0;
        else
            main_clk_cycles <= main_clk_cycles + 1;
    end

    always @(posedge clk) begin
        if (!clk_period_initialized) begin
            clk_period_initialized = 1'b1;
            last_clk_rise_time = $time;
        end else begin
            if (($time - last_clk_rise_time) != MAIN_CLK_PERIOD_NS) begin
                total_errors = total_errors + 1;
                clock_errors = clock_errors + 1;
                $display("[ERROR][CLOCK] clk period mismatch at %0t ns: expected %0d ns got %0d ns",
                         $time, MAIN_CLK_PERIOD_NS, $time - last_clk_rise_time);
            end
            last_clk_rise_time = $time;
        end
    end

    always @(posedge clk_pwm) begin
        if (!clk_pwm_period_initialized) begin
            clk_pwm_period_initialized = 1'b1;
            last_clk_pwm_rise_time = $time;
        end else begin
            if (($time - last_clk_pwm_rise_time) != PWM_CLK_PERIOD_NS) begin
                total_errors = total_errors + 1;
                clock_errors = clock_errors + 1;
                $display("[ERROR][CLOCK] clk_pwm period mismatch at %0t ns: expected %0d ns got %0d ns",
                         $time, PWM_CLK_PERIOD_NS, $time - last_clk_pwm_rise_time);
            end
            last_clk_pwm_rise_time = $time;
        end
    end

    always @(posedge clk) begin
        if (rst) begin
            prev_digital_data    <= digital_data;
            prev_data_valid      <= 1'b0;
            last_data_valid_cycle = 0;
            data_interval_armed   = 1'b0;
        end else begin
            if (!data_valid && (digital_data !== prev_digital_data)) begin
                total_errors = total_errors + 1;
                data_stability_errors = data_stability_errors + 1;
                $display("[ERROR][DATA_STABILITY] digital_data changed without data_valid at %0t ns", $time);
            end

            if (prev_data_valid && data_valid) begin
                total_errors = total_errors + 1;
                data_stability_errors = data_stability_errors + 1;
                $display("[ERROR][DATA_VALID] data_valid wider than one clk cycle at %0t ns", $time);
            end

            if (data_valid) begin
                observed_data_interval_cycles = cycles_per_update(current_fsel_cfg);
                if (data_interval_armed) begin
                    if ((main_clk_cycles - last_data_valid_cycle) != observed_data_interval_cycles) begin
                        total_errors = total_errors + 1;
                        timing_errors = timing_errors + 1;
                        $display("[ERROR][FSEL_TIMING] data_valid interval mismatch at %0t ns: expected %0d cycles got %0d cycles for f_sel=%0d",
                                 $time, observed_data_interval_cycles, main_clk_cycles - last_data_valid_cycle, current_fsel_cfg);
                    end
                end
                last_data_valid_cycle = main_clk_cycles;
                data_interval_armed = 1'b1;
            end

            prev_digital_data <= digital_data;
            prev_data_valid   <= data_valid;
        end
    end

    always @(negedge clk or posedge rst) begin
        if (rst) begin
            prev_sensor_sel <= {NUM_SENSORS{1'b0}};
        end else begin
            if (has_unknown_256(sensor_sel)) begin
                total_errors = total_errors + 1;
                sensor_errors = sensor_errors + 1;
                $display("[ERROR][X_CHECK] sensor_sel has X/Z at %0t ns", $time);
            end
            if (sensor_sel !== prev_sensor_sel)
                sensor_activity_seen = 1'b1;
            prev_sensor_sel <= sensor_sel;
        end
    end

    always @(negedge clk_pwm or posedge rst) begin
        if (rst) begin
            prev_freeze_pwm          <= 1'b0;
            freeze_pwm_grace_edges    = 0;
            freeze_violation_reported <= 1'b0;
        end else begin
            if (!prev_freeze_pwm && freeze) begin
                freeze_pwm_grace_edges    = 4;
                freeze_violation_reported <= 1'b0;
            end else if (freeze_pwm_grace_edges > 0) begin
                freeze_pwm_grace_edges = freeze_pwm_grace_edges - 1;
            end

            if (has_unknown_16(pwm_out)) begin
                total_errors = total_errors + 1;
                pwm_errors = pwm_errors + 1;
                $display("[ERROR][X_CHECK] pwm_out has X/Z at %0t ns: pwm_out=%0h", $time, pwm_out);
            end

            if (pwm_out !== {NUM_ACTUATORS{1'b0}})
                pwm_activity_seen = 1'b1;

            if (freeze && (freeze_pwm_grace_edges == 0) && (pwm_out !== {NUM_ACTUATORS{1'b0}}) && !freeze_violation_reported) begin
                total_errors = total_errors + 1;
                freeze_errors = freeze_errors + 1;
                freeze_violation_reported <= 1'b1;
                $display("[ERROR][FREEZE] pwm_out not zero during freeze at %0t ns: pwm_out=%0h", $time, pwm_out);
            end

            if (!freeze)
                freeze_violation_reported <= 1'b0;

            prev_freeze_pwm <= freeze;
        end
    end

    function integer cycles_per_update;
        input [3:0] f_sel_value;
        begin
            case (f_sel_value)
                4'd0: cycles_per_update = 2;
                4'd1: cycles_per_update = 4;
                4'd2: cycles_per_update = 8;
                4'd3: cycles_per_update = 16;
                default: cycles_per_update = (2 << f_sel_value);
            endcase
        end
    endfunction

    function integer expected_active_lanes;
        input [1:0] mode_value;
        begin
            case (mode_value)
                2'd0: expected_active_lanes = 16;
                2'd1: expected_active_lanes = 8;
                2'd2: expected_active_lanes = 4;
                default: expected_active_lanes = 2;
            endcase
        end
    endfunction

    function [NUM_ACTUATORS-1:0] expected_active_mask;
        input [1:0] mode_value;
        input [2:0] bank_value;
        begin
            case (mode_value)
                2'd0: expected_active_mask = 16'hFFFF;
                2'd1: expected_active_mask = bank_value[0] ? 16'hFF00 : 16'h00FF;
                2'd2: begin
                    case (bank_value[1:0])
                        2'd0: expected_active_mask = 16'h000F;
                        2'd1: expected_active_mask = 16'h00F0;
                        2'd2: expected_active_mask = 16'h0F00;
                        default: expected_active_mask = 16'hF000;
                    endcase
                end
                default: begin
                    case (bank_value[2:0])
                        3'd0: expected_active_mask = 16'h0003;
                        3'd1: expected_active_mask = 16'h000C;
                        3'd2: expected_active_mask = 16'h0030;
                        3'd3: expected_active_mask = 16'h00C0;
                        3'd4: expected_active_mask = 16'h0300;
                        3'd5: expected_active_mask = 16'h0C00;
                        3'd6: expected_active_mask = 16'h3000;
                        default: expected_active_mask = 16'hC000;
                    endcase
                end
            endcase
        end
    endfunction

    function integer count_ones_256;
        input [NUM_SENSORS-1:0] value;
        integer bit_idx;
        begin
            count_ones_256 = 0;
            for (bit_idx = 0; bit_idx < NUM_SENSORS; bit_idx = bit_idx + 1)
                count_ones_256 = count_ones_256 + value[bit_idx];
        end
    endfunction

    function integer has_unknown_256;
        input [NUM_SENSORS-1:0] value;
        begin
            has_unknown_256 = (^value === 1'bx);
        end
    endfunction

    function integer has_unknown_16;
        input [NUM_ACTUATORS-1:0] value;
        begin
            has_unknown_16 = (^value === 1'bx);
        end
    endfunction

    task reset_reference_model;
        integer duty_idx;
        begin
            expected_bank = 3'd0;
            for (duty_idx = 0; duty_idx < NUM_ACTUATORS; duty_idx = duty_idx + 1)
                expected_duty_cycles[duty_idx] = 8'h00;
        end
    endtask

    task wait_main_cycles;
        input integer cycle_count;
        integer cycle_idx;
        begin
            for (cycle_idx = 0; cycle_idx < cycle_count; cycle_idx = cycle_idx + 1)
                @(posedge clk);
        end
    endtask

    task wait_pwm_periods;
        input integer period_count;
        integer edge_idx;
        begin
            for (edge_idx = 0; edge_idx < (period_count * PWM_PERIOD_CYCLES); edge_idx = edge_idx + 1)
                @(negedge clk_pwm);
        end
    endtask

    task generate_random_data;
        output [DIGITAL_DATA_WIDTH-1:0] data_out;
        begin
            data_out = {$random, $random, $random, $random};
        end
    endtask

    task build_uniform_payload;
        input [7:0] duty_value;
        input integer active_words;
        output [DIGITAL_DATA_WIDTH-1:0] data_out;
        integer word_idx;
        begin
            data_out = {DIGITAL_DATA_WIDTH{1'b0}};
            for (word_idx = 0; word_idx < NUM_ACTUATORS; word_idx = word_idx + 1) begin
                if (word_idx < active_words)
                    data_out[word_idx*DATA_WIDTH +: DATA_WIDTH] = duty_value;
            end
        end
    endtask

    task build_mode0_duty_payload;
        output [DIGITAL_DATA_WIDTH-1:0] data_out;
        begin
            data_out = {DIGITAL_DATA_WIDTH{1'b0}};
            data_out[0*DATA_WIDTH +: DATA_WIDTH]  = 8'h00;
            data_out[1*DATA_WIDTH +: DATA_WIDTH]  = 8'hFF;
            data_out[2*DATA_WIDTH +: DATA_WIDTH]  = 8'h80;
            data_out[3*DATA_WIDTH +: DATA_WIDTH]  = 8'h40;
            data_out[4*DATA_WIDTH +: DATA_WIDTH]  = 8'h20;
            data_out[5*DATA_WIDTH +: DATA_WIDTH]  = 8'h10;
            data_out[6*DATA_WIDTH +: DATA_WIDTH]  = 8'h08;
            data_out[7*DATA_WIDTH +: DATA_WIDTH]  = 8'h04;
            data_out[8*DATA_WIDTH +: DATA_WIDTH]  = 8'h02;
            data_out[9*DATA_WIDTH +: DATA_WIDTH]  = 8'h01;
            data_out[10*DATA_WIDTH +: DATA_WIDTH] = 8'h7F;
            data_out[11*DATA_WIDTH +: DATA_WIDTH] = 8'hAA;
            data_out[12*DATA_WIDTH +: DATA_WIDTH] = 8'h55;
            data_out[13*DATA_WIDTH +: DATA_WIDTH] = 8'hC0;
            data_out[14*DATA_WIDTH +: DATA_WIDTH] = 8'h3F;
            data_out[15*DATA_WIDTH +: DATA_WIDTH] = 8'h99;
        end
    endtask

    task apply_reset;
        begin
            $display("[TB INFO] Applying reset...");
            rst          = 1'b1;
            cfg_wr       = 1'b0;
            lane_sel     = 4'd0;
            f_sel        = 4'd0;
            mode_wr      = 1'b0;
            mode_in      = 2'd0;
            data_valid   = 1'b0;
            digital_data = {DIGITAL_DATA_WIDTH{1'b0}};
            freeze       = 1'b0;

            current_fsel_cfg    = 4'd0;
            current_mode_cfg    = 2'd0;
            prev_digital_data   = {DIGITAL_DATA_WIDTH{1'b0}};
            prev_data_valid     = 1'b0;
            data_interval_armed = 1'b0;
            protocol_check_active = 1'b0;
            reset_reference_model();

            if (rst !== 1'b1) begin
                total_errors = total_errors + 1;
                reset_errors = reset_errors + 1;
                $display("[ERROR][RESET] rst did not start high");
            end

            wait_main_cycles(2);
            @(negedge clk);
            rst = 1'b0;
            wait_main_cycles(2);
        end
    endtask

    task verify_reset_sanity;
        begin
            $display("[TB INFO] Running reset sanity checks...");
            if (has_unknown_256(sensor_sel)) begin
                total_errors = total_errors + 1;
                reset_errors = reset_errors + 1;
                $display("[ERROR][RESET] sensor_sel has X/Z after reset release at %0t ns", $time);
            end
            if (has_unknown_16(pwm_out)) begin
                total_errors = total_errors + 1;
                reset_errors = reset_errors + 1;
                $display("[ERROR][RESET] pwm_out has X/Z after reset release at %0t ns", $time);
            end
            if (pwm_out !== {NUM_ACTUATORS{1'b0}}) begin
                total_errors = total_errors + 1;
                reset_errors = reset_errors + 1;
                $display("[ERROR][RESET] pwm_out not zero after reset release at %0t ns: pwm_out=%0h", $time, pwm_out);
            end
        end
    endtask

    task configure_lane_frequency;
        input [3:0] lane_value;
        input [3:0] f_sel_value;
        begin
            @(negedge clk);
            cfg_wr   = 1'b1;
            lane_sel = lane_value;
            f_sel    = f_sel_value;
            @(posedge clk);
            @(negedge clk);
            cfg_wr   = 1'b0;
        end
    endtask

    task configure_all_lanes;
        input [3:0] f_sel_value;
        integer lane_idx;
        begin
            $display("[TB INFO] Configuring all lanes with f_sel=%0d", f_sel_value);
            for (lane_idx = 0; lane_idx < NUM_LANES; lane_idx = lane_idx + 1)
                configure_lane_frequency(lane_idx[3:0], f_sel_value);

            current_fsel_cfg    = f_sel_value;
            fsel_covered[f_sel_value[1:0]] = 1'b1;
            data_interval_armed = 1'b0;
            f_sel               = f_sel_value;
            lane_sel            = 4'd0;
        end
    endtask

    task drive_cfg_without_write;
        input [3:0] lane_value;
        input [3:0] f_sel_value;
        input integer hold_cycles;
        begin
            $display("[TB INFO] Driving cfg inputs without cfg_wr to verify write protection...");
            @(negedge clk);
            cfg_wr   = 1'b0;
            lane_sel = lane_value;
            f_sel    = f_sel_value;
            wait_main_cycles(hold_cycles);
            @(negedge clk);
            lane_sel = 4'd0;
            f_sel    = current_fsel_cfg;
        end
    endtask

    task set_mode;
        input [1:0] new_mode;
        begin
            $display("[TB INFO] Setting mode=%0d", new_mode);
            @(negedge clk);
            mode_wr = 1'b1;
            mode_in = new_mode;
            @(posedge clk);
            @(negedge clk);
            mode_wr = 1'b0;

            current_mode_cfg      = new_mode;
            mode_covered[new_mode] = 1'b1;
        end
    endtask

    task drive_mode_without_write;
        input [1:0] new_mode;
        input integer hold_cycles;
        begin
            $display("[TB INFO] Driving mode_in without mode_wr to verify write protection...");
            @(negedge clk);
            mode_wr = 1'b0;
            mode_in = new_mode;
            wait_main_cycles(hold_cycles);
            @(negedge clk);
            mode_in = current_mode_cfg;
        end
    endtask

    task predict_model_update;
        input [DIGITAL_DATA_WIDTH-1:0] new_data;
        integer duty_idx;
        begin
            case (current_mode_cfg)
                2'd0: begin
                    for (duty_idx = 0; duty_idx < NUM_ACTUATORS; duty_idx = duty_idx + 1)
                        expected_duty_cycles[duty_idx] = new_data[duty_idx*DATA_WIDTH +: DATA_WIDTH];
                    expected_bank = 3'd0;
                end
                2'd1: begin
                    if (expected_bank[0] == 1'b0) begin
                        for (duty_idx = 0; duty_idx < 8; duty_idx = duty_idx + 1)
                            expected_duty_cycles[duty_idx] = new_data[duty_idx*DATA_WIDTH +: DATA_WIDTH];
                        expected_bank = 3'd1;
                    end else begin
                        for (duty_idx = 0; duty_idx < 8; duty_idx = duty_idx + 1)
                            expected_duty_cycles[duty_idx + 8] = new_data[duty_idx*DATA_WIDTH +: DATA_WIDTH];
                        expected_bank = 3'd0;
                    end
                end
                2'd2: begin
                    case (expected_bank[1:0])
                        2'd0: begin
                            for (duty_idx = 0; duty_idx < 4; duty_idx = duty_idx + 1)
                                expected_duty_cycles[duty_idx] = new_data[duty_idx*DATA_WIDTH +: DATA_WIDTH];
                            expected_bank = 3'd1;
                        end
                        2'd1: begin
                            for (duty_idx = 0; duty_idx < 4; duty_idx = duty_idx + 1)
                                expected_duty_cycles[duty_idx + 4] = new_data[duty_idx*DATA_WIDTH +: DATA_WIDTH];
                            expected_bank = 3'd2;
                        end
                        2'd2: begin
                            for (duty_idx = 0; duty_idx < 4; duty_idx = duty_idx + 1)
                                expected_duty_cycles[duty_idx + 8] = new_data[duty_idx*DATA_WIDTH +: DATA_WIDTH];
                            expected_bank = 3'd3;
                        end
                        default: begin
                            for (duty_idx = 0; duty_idx < 4; duty_idx = duty_idx + 1)
                                expected_duty_cycles[duty_idx + 12] = new_data[duty_idx*DATA_WIDTH +: DATA_WIDTH];
                            expected_bank = 3'd0;
                        end
                    endcase
                end
                default: begin
                    case (expected_bank[2:0])
                        3'd0: begin
                            expected_duty_cycles[0] = new_data[0*DATA_WIDTH +: DATA_WIDTH];
                            expected_duty_cycles[1] = new_data[1*DATA_WIDTH +: DATA_WIDTH];
                            expected_bank = 3'd1;
                        end
                        3'd1: begin
                            expected_duty_cycles[2] = new_data[0*DATA_WIDTH +: DATA_WIDTH];
                            expected_duty_cycles[3] = new_data[1*DATA_WIDTH +: DATA_WIDTH];
                            expected_bank = 3'd2;
                        end
                        3'd2: begin
                            expected_duty_cycles[4] = new_data[0*DATA_WIDTH +: DATA_WIDTH];
                            expected_duty_cycles[5] = new_data[1*DATA_WIDTH +: DATA_WIDTH];
                            expected_bank = 3'd3;
                        end
                        3'd3: begin
                            expected_duty_cycles[6] = new_data[0*DATA_WIDTH +: DATA_WIDTH];
                            expected_duty_cycles[7] = new_data[1*DATA_WIDTH +: DATA_WIDTH];
                            expected_bank = 3'd4;
                        end
                        3'd4: begin
                            expected_duty_cycles[8] = new_data[0*DATA_WIDTH +: DATA_WIDTH];
                            expected_duty_cycles[9] = new_data[1*DATA_WIDTH +: DATA_WIDTH];
                            expected_bank = 3'd5;
                        end
                        3'd5: begin
                            expected_duty_cycles[10] = new_data[0*DATA_WIDTH +: DATA_WIDTH];
                            expected_duty_cycles[11] = new_data[1*DATA_WIDTH +: DATA_WIDTH];
                            expected_bank = 3'd6;
                        end
                        3'd6: begin
                            expected_duty_cycles[12] = new_data[0*DATA_WIDTH +: DATA_WIDTH];
                            expected_duty_cycles[13] = new_data[1*DATA_WIDTH +: DATA_WIDTH];
                            expected_bank = 3'd7;
                        end
                        default: begin
                            expected_duty_cycles[14] = new_data[0*DATA_WIDTH +: DATA_WIDTH];
                            expected_duty_cycles[15] = new_data[1*DATA_WIDTH +: DATA_WIDTH];
                            expected_bank = 3'd0;
                        end
                    endcase
                end
            endcase
        end
    endtask

    task wait_for_selected_update_boundary;
        input [3:0] f_sel_value;
        integer update_cycles;
        begin
            update_cycles = cycles_per_update(f_sel_value);
            while (((main_clk_cycles + 1) % update_cycles) != 0)
                @(posedge clk);
        end
    endtask

    task pulse_synchronous_data_update;
        input [DIGITAL_DATA_WIDTH-1:0] new_data;
        begin
            @(negedge clk);
            digital_data = new_data;
            data_valid   = 1'b1;
            @(posedge clk);
            if (!freeze)
                predict_model_update(new_data);
            @(negedge clk);
            data_valid = 1'b0;
        end
    endtask

    task drive_payload_at_selected_rate;
        input [3:0] f_sel_value;
        input integer num_updates;
        input [DIGITAL_DATA_WIDTH-1:0] payload;
        integer update_idx;
        begin
            data_interval_armed = 1'b0;
            for (update_idx = 0; update_idx < num_updates; update_idx = update_idx + 1) begin
                wait_for_selected_update_boundary(f_sel_value);
                pulse_synchronous_data_update(payload);
            end
            data_interval_armed = 1'b0;
        end
    endtask

    task drive_data_at_selected_rate;
        input [3:0] f_sel_value;
        input integer num_updates;
        integer update_idx;
        reg [DIGITAL_DATA_WIDTH-1:0] next_data;
        begin
            $display("[TB INFO] Driving %0d synchronized random updates for f_sel=%0d", num_updates, f_sel_value);
            data_interval_armed = 1'b0;
            for (update_idx = 0; update_idx < num_updates; update_idx = update_idx + 1) begin
                generate_random_data(next_data);
                wait_for_selected_update_boundary(f_sel_value);
                pulse_synchronous_data_update(next_data);
            end
            data_interval_armed = 1'b0;
        end
    endtask

    task wait_for_sensor_change;
        input integer timeout_cycles;
        output integer delta_cycles;
        output reg timed_out;
        reg [NUM_SENSORS-1:0] start_sensor_sel;
        integer start_cycle;
        integer waited_cycles;
        begin
            start_sensor_sel = sensor_sel;
            start_cycle      = main_clk_cycles;
            waited_cycles    = 0;
            timed_out        = 1'b0;

            while ((sensor_sel === start_sensor_sel) && (waited_cycles < timeout_cycles)) begin
                @(negedge clk);
                waited_cycles = waited_cycles + 1;
            end

            delta_cycles = main_clk_cycles - start_cycle;
            if (sensor_sel === start_sensor_sel)
                timed_out = 1'b1;
        end
    endtask

    task check_sensor_interval;
        input [3:0] expected_fsel;
        input integer samples_to_check;
        integer sample_idx;
        integer delta_cycles;
        integer expected_cycles;
        reg timed_out;
        begin
            expected_cycles = cycles_per_update(expected_fsel);
            wait_for_sensor_change(expected_cycles + 4, delta_cycles, timed_out);
            if (timed_out) begin
                total_errors = total_errors + 1;
                if (protocol_check_active)
                    config_errors = config_errors + 1;
                else
                    sensor_errors = sensor_errors + 1;
                $display("[ERROR][SENSOR_SCAN] sensor_sel did not change within %0d cycles for f_sel=%0d", expected_cycles + 4, expected_fsel);
            end

            for (sample_idx = 0; sample_idx < samples_to_check; sample_idx = sample_idx + 1) begin
                wait_for_sensor_change(expected_cycles + 4, delta_cycles, timed_out);
                if (timed_out) begin
                    total_errors = total_errors + 1;
                    if (protocol_check_active)
                        config_errors = config_errors + 1;
                    else
                        sensor_errors = sensor_errors + 1;
                    $display("[ERROR][SENSOR_SCAN] sensor_sel stalled for f_sel=%0d at %0t ns", expected_fsel, $time);
                end else if (delta_cycles != expected_cycles) begin
                    total_errors = total_errors + 1;
                    if (protocol_check_active)
                        config_errors = config_errors + 1;
                    else
                        sensor_errors = sensor_errors + 1;
                    $display("[ERROR][SENSOR_SCAN] sensor_sel interval mismatch at %0t ns: expected %0d cycles got %0d cycles for f_sel=%0d",
                             $time, expected_cycles, delta_cycles, expected_fsel);
                end
            end
        end
    endtask

    task check_sensor_hotcount;
        input [1:0] expected_mode;
        input integer sample_count;
        integer sample_idx;
        integer hotcount_value;
        integer expected_count;
        integer delta_cycles;
        reg timed_out;
        begin
            expected_count = expected_active_lanes(expected_mode);
            wait_for_sensor_change(cycles_per_update(current_fsel_cfg) + 4, delta_cycles, timed_out);
            if (timed_out) begin
                total_errors = total_errors + 1;
                if (protocol_check_active)
                    config_errors = config_errors + 1;
                else
                    sensor_errors = sensor_errors + 1;
                $display("[ERROR][SENSOR_SCAN] sensor_sel did not react after mode=%0d selection", expected_mode);
            end

            for (sample_idx = 0; sample_idx < sample_count; sample_idx = sample_idx + 1) begin
                @(negedge clk);
                if (has_unknown_256(sensor_sel)) begin
                    total_errors = total_errors + 1;
                    if (protocol_check_active)
                        config_errors = config_errors + 1;
                    else
                        sensor_errors = sensor_errors + 1;
                    $display("[ERROR][SENSOR_SCAN] sensor_sel has X/Z while checking mode=%0d at %0t ns", expected_mode, $time);
                end else begin
                    hotcount_value = count_ones_256(sensor_sel);
                    if (hotcount_value != expected_count) begin
                        total_errors = total_errors + 1;
                        if (protocol_check_active)
                            config_errors = config_errors + 1;
                        else
                            sensor_errors = sensor_errors + 1;
                        $display("[ERROR][SENSOR_SCAN] sensor_sel hotcount mismatch at %0t ns: expected %0d got %0d for mode=%0d",
                                 $time, expected_count, hotcount_value, expected_mode);
                    end
                end
            end
        end
    endtask

    task measure_pwm_high_counts;
        input integer sample_cycles;
        integer cycle_idx;
        integer actuator_idx;
        begin
            for (actuator_idx = 0; actuator_idx < NUM_ACTUATORS; actuator_idx = actuator_idx + 1)
                pwm_high_counts[actuator_idx] = 0;

            for (cycle_idx = 0; cycle_idx < sample_cycles; cycle_idx = cycle_idx + 1) begin
                @(negedge clk_pwm);
                for (actuator_idx = 0; actuator_idx < NUM_ACTUATORS; actuator_idx = actuator_idx + 1) begin
                    if (pwm_out[actuator_idx] === 1'b1)
                        pwm_high_counts[actuator_idx] = pwm_high_counts[actuator_idx] + 1;
                end
            end
        end
    endtask

    task check_pwm_against_model_mode0;
        integer actuator_idx;
        begin
            wait_pwm_periods(2);
            measure_pwm_high_counts(PWM_PERIOD_CYCLES);
            for (actuator_idx = 0; actuator_idx < NUM_ACTUATORS; actuator_idx = actuator_idx + 1) begin
                if (pwm_high_counts[actuator_idx] != expected_duty_cycles[actuator_idx]) begin
                    total_errors = total_errors + 1;
                    pwm_errors = pwm_errors + 1;
                    $display("[ERROR][PWM_DUTY] actuator %0d duty mismatch at %0t ns: expected %0d high cycles got %0d",
                             actuator_idx, $time, expected_duty_cycles[actuator_idx], pwm_high_counts[actuator_idx]);
                end
            end
        end
    endtask

    task check_pwm_mask;
        input [NUM_ACTUATORS-1:0] expected_mask;
        integer actuator_idx;
        begin
            wait_pwm_periods(2);
            measure_pwm_high_counts(PWM_PERIOD_CYCLES);
            for (actuator_idx = 0; actuator_idx < NUM_ACTUATORS; actuator_idx = actuator_idx + 1) begin
                if (expected_mask[actuator_idx]) begin
                    if (pwm_high_counts[actuator_idx] != (PWM_PERIOD_CYCLES - 1)) begin
                        total_errors = total_errors + 1;
                        mode_errors = mode_errors + 1;
                        $display("[ERROR][MODE_MASK] actuator %0d expected active at %0t ns but measured %0d high cycles",
                                 actuator_idx, $time, pwm_high_counts[actuator_idx]);
                    end
                end else if (pwm_high_counts[actuator_idx] != 0) begin
                    total_errors = total_errors + 1;
                    mode_errors = mode_errors + 1;
                    $display("[ERROR][MODE_MASK] actuator %0d expected inactive at %0t ns but measured %0d high cycles",
                             actuator_idx, $time, pwm_high_counts[actuator_idx]);
                end
            end
        end
    endtask

    task run_clock_reset_test;
        begin
            $display("[TB INFO] Running Test 1: clock and reset sanity");
            verify_reset_sanity();
        end
    endtask

    task run_config_protocol_test;
        begin
            $display("[TB INFO] Running Test 2: configuration and mode write protocol");
            protocol_check_active = 1'b1;
            configure_all_lanes(4'd0);
            check_sensor_interval(4'd0, 2);
            drive_cfg_without_write(4'd0, 4'd3, 20);
            check_sensor_interval(4'd0, 2);
            configure_all_lanes(4'd3);
            check_sensor_interval(4'd3, 2);
            configure_all_lanes(4'd0);
            check_sensor_interval(4'd0, 2);

            set_mode(2'd0);
            check_sensor_hotcount(2'd0, 4);
            drive_mode_without_write(2'd3, 10);
            check_sensor_hotcount(2'd0, 4);
            set_mode(2'd3);
            check_sensor_hotcount(2'd3, 4);
            set_mode(2'd0);
            check_sensor_hotcount(2'd0, 4);
            protocol_check_active = 1'b0;
        end
    endtask

    task run_fsel_timing_test;
        integer fsel_idx;
        begin
            $display("[TB INFO] Running Test 3: f_sel-based data update timing");
            set_mode(2'd0);
            for (fsel_idx = 0; fsel_idx < 4; fsel_idx = fsel_idx + 1) begin
                configure_all_lanes(fsel_idx[3:0]);
                check_sensor_interval(fsel_idx[3:0], 2);
                drive_data_at_selected_rate(fsel_idx[3:0], 4);
            end
            configure_all_lanes(4'd0);
        end
    endtask

    task run_pwm_duty_test;
        reg [DIGITAL_DATA_WIDTH-1:0] duty_payload;
        begin
            $display("[TB INFO] Running Test 6: PWM duty correctness");
            configure_all_lanes(4'd0);
            set_mode(2'd0);
            build_mode0_duty_payload(duty_payload);
            drive_payload_at_selected_rate(4'd0, 1, duty_payload);
            check_pwm_against_model_mode0();
        end
    endtask

    task run_mode_pwm_mask_test;
        input [1:0] mode_value;
        input integer words_per_update;
        reg [DIGITAL_DATA_WIDTH-1:0] zero_payload;
        reg [DIGITAL_DATA_WIDTH-1:0] ff_payload;
        reg [NUM_ACTUATORS-1:0] expected_mask_value;
        integer warmup_updates;
        integer update_idx;
        begin
            build_uniform_payload(8'h00, NUM_ACTUATORS, zero_payload);
            build_uniform_payload(8'hFF, words_per_update, ff_payload);

            set_mode(2'd0);
            drive_payload_at_selected_rate(4'd0, 1, zero_payload);

            if (mode_value != 2'd0)
                set_mode(mode_value);

            check_sensor_hotcount(mode_value, 4);

            warmup_updates = (1 << mode_value);
            for (update_idx = 0; update_idx < warmup_updates; update_idx = update_idx + 1)
                drive_payload_at_selected_rate(4'd0, 1, ff_payload);

            expected_mask_value = expected_active_mask(mode_value, expected_bank);
            check_pwm_mask(expected_mask_value);

            for (update_idx = 1; update_idx < warmup_updates; update_idx = update_idx + 1) begin
                drive_payload_at_selected_rate(4'd0, 1, ff_payload);
                expected_mask_value = expected_active_mask(mode_value, expected_bank);
                check_pwm_mask(expected_mask_value);
            end
        end
    endtask

    task run_mode_behavior_test;
        begin
            $display("[TB INFO] Running Test 4: mode behavior and active masks");
            configure_all_lanes(4'd0);
            run_mode_pwm_mask_test(2'd0, 16);
            run_mode_pwm_mask_test(2'd1, 8);
            run_mode_pwm_mask_test(2'd2, 4);
            run_mode_pwm_mask_test(2'd3, 2);
            set_mode(2'd0);
        end
    endtask

    task run_freeze_test;
        reg [DIGITAL_DATA_WIDTH-1:0] ff_payload;
        reg [DIGITAL_DATA_WIDTH-1:0] zero_payload;
        reg [NUM_SENSORS-1:0] frozen_sensor_sel;
        integer cycle_idx;
        begin
            $display("[TB INFO] Running Test 5: freeze behavior");
            build_uniform_payload(8'hFF, NUM_ACTUATORS, ff_payload);
            build_uniform_payload(8'h00, NUM_ACTUATORS, zero_payload);

            configure_all_lanes(4'd0);
            set_mode(2'd0);
            drive_payload_at_selected_rate(4'd0, 1, ff_payload);
            check_pwm_mask(16'hFFFF);

            @(negedge clk);
            freeze = 1'b1;
            freeze_covered[1] = 1'b1;

            wait_main_cycles(cycles_per_update(current_fsel_cfg) + 1);
            frozen_sensor_sel = sensor_sel;
            wait_main_cycles(20);
            if (sensor_sel !== frozen_sensor_sel) begin
                total_errors = total_errors + 1;
                freeze_errors = freeze_errors + 1;
                $display("[ERROR][FREEZE] sensor_sel changed during freeze at %0t ns", $time);
            end

            drive_payload_at_selected_rate(4'd0, 1, zero_payload);
            wait_pwm_periods(1);
            if (pwm_out !== {NUM_ACTUATORS{1'b0}}) begin
                total_errors = total_errors + 1;
                freeze_errors = freeze_errors + 1;
                $display("[ERROR][FREEZE] pwm_out not held low during freeze after ignored update at %0t ns", $time);
            end

            @(negedge clk);
            freeze = 1'b0;
            freeze_covered[0] = 1'b1;
            check_pwm_mask(16'hFFFF);
        end
    endtask

    task run_sensor_scan_test;
        begin
            $display("[TB INFO] Running Test 7: sensor_sel scan correctness");
            configure_all_lanes(4'd0);
            set_mode(2'd0);
            check_sensor_interval(4'd0, 2);
            check_sensor_hotcount(2'd0, 4);
            set_mode(2'd1);
            check_sensor_hotcount(2'd1, 4);
            set_mode(2'd2);
            check_sensor_hotcount(2'd2, 4);
            set_mode(2'd3);
            check_sensor_hotcount(2'd3, 4);
            set_mode(2'd0);
        end
    endtask

    task finalize_coverage_checks;
        begin
            if (mode_covered !== 4'b1111) begin
                total_errors = total_errors + 1;
                mode_errors = mode_errors + 1;
                $display("[ERROR][COVERAGE] Not all modes were exercised: mode_covered=%b", mode_covered);
            end
            if (fsel_covered !== 4'b1111) begin
                total_errors = total_errors + 1;
                timing_errors = timing_errors + 1;
                $display("[ERROR][COVERAGE] Not all f_sel values were exercised: fsel_covered=%b", fsel_covered);
            end
            if (freeze_covered !== 2'b11) begin
                total_errors = total_errors + 1;
                freeze_errors = freeze_errors + 1;
                $display("[ERROR][COVERAGE] Freeze on/off coverage incomplete: freeze_covered=%b", freeze_covered);
            end
            if (!pwm_activity_seen) begin
                total_errors = total_errors + 1;
                pwm_errors = pwm_errors + 1;
                $display("[ERROR][COVERAGE] pwm_out never showed activity");
            end
            if (!sensor_activity_seen) begin
                total_errors = total_errors + 1;
                sensor_errors = sensor_errors + 1;
                $display("[ERROR][COVERAGE] sensor_sel never changed");
            end
        end
    endtask

    task print_test_summary;
        begin
            $display("========================================");
            $display("SELF-CHECKING TEST SUMMARY");
            $display("Clock checks:             %s", (clock_errors  == 0) ? "PASS" : "FAIL");
            $display("Reset checks:             %s", (reset_errors  == 0) ? "PASS" : "FAIL");
            $display("Config protocol checks:   %s", (config_errors == 0) ? "PASS" : "FAIL");
            $display("f_sel timing checks:      %s", (timing_errors == 0) ? "PASS" : "FAIL");
            $display("Data stability checks:    %s", (data_stability_errors == 0) ? "PASS" : "FAIL");
            $display("Mode checks:              %s", (mode_errors   == 0) ? "PASS" : "FAIL");
            $display("Freeze checks:            %s", (freeze_errors == 0) ? "PASS" : "FAIL");
            $display("PWM duty checks:          %s", (pwm_errors    == 0) ? "PASS" : "FAIL");
            $display("Sensor scan checks:       %s", (sensor_errors == 0) ? "PASS" : "FAIL");
            $display("Mode coverage:            %b", mode_covered);
            $display("f_sel coverage:           %b", fsel_covered);
            $display("Freeze coverage:          %b", freeze_covered);
            $display("PWM activity seen:        %s", pwm_activity_seen   ? "YES" : "NO");
            $display("Sensor activity seen:     %s", sensor_activity_seen ? "YES" : "NO");
            $display("Total errors:             %0d", total_errors);
            if (total_errors == 0)
                $display("RESULT: TEST PASS");
            else
                $display("RESULT: TEST FAIL");
            $display("========================================");
        end
    endtask

    initial begin
        clk                     = 1'b0;
        clk_pwm                 = 1'b0;
        rst                     = 1'b1;
        cfg_wr                  = 1'b0;
        lane_sel                = 4'd0;
        f_sel                   = 4'd0;
        mode_wr                 = 1'b0;
        mode_in                 = 2'd0;
        data_valid              = 1'b0;
        digital_data            = {DIGITAL_DATA_WIDTH{1'b0}};
        freeze                  = 1'b0;
        total_errors            = 0;
        clock_errors            = 0;
        reset_errors            = 0;
        config_errors           = 0;
        timing_errors           = 0;
        data_stability_errors   = 0;
        mode_errors             = 0;
        freeze_errors           = 0;
        pwm_errors              = 0;
        sensor_errors           = 0;
        mode_covered            = 4'b0000;
        fsel_covered            = 4'b0000;
        freeze_covered          = 2'b01;
        pwm_activity_seen       = 1'b0;
        sensor_activity_seen    = 1'b0;
        current_fsel_cfg        = 4'd0;
        current_mode_cfg        = 2'd0;
        prev_digital_data       = {DIGITAL_DATA_WIDTH{1'b0}};
        prev_data_valid         = 1'b0;
        data_interval_armed     = 1'b0;
        protocol_check_active   = 1'b0;
        prev_sensor_sel         = {NUM_SENSORS{1'b0}};
        prev_freeze_pwm         = 1'b0;
        freeze_pwm_grace_edges  = 0;
        freeze_violation_reported = 1'b0;
        clk_period_initialized  = 1'b0;
        clk_pwm_period_initialized = 1'b0;

        for (idx = 0; idx < NUM_ACTUATORS; idx = idx + 1) begin
            expected_duty_cycles[idx] = 8'h00;
            pwm_high_counts[idx]      = 0;
        end

        $dumpfile("dv/work/waveform.vcd");
        $dumpvars(0, asic_256_tb);

        apply_reset();
        run_clock_reset_test();
        run_config_protocol_test();
        run_fsel_timing_test();
        run_pwm_duty_test();
        run_mode_behavior_test();
        run_freeze_test();
        run_sensor_scan_test();
        finalize_coverage_checks();
        print_test_summary();

        if (total_errors != 0) begin
`ifdef __ICARUS__
            $finish_and_return(1);
`else
            $finish;
`endif
        end

        $display("[TB INFO] Simulation finished successfully.");
        $finish;
    end

endmodule
