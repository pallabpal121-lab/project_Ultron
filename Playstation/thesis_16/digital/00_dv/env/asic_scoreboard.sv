// ========================================================================
// ASIC Scoreboard (Cycle-Accurate PWM, Mode & Sensor Protocol Checker)
// ========================================================================
`ifndef ASIC_SCOREBOARD_SV
`define ASIC_SCOREBOARD_SV

// Declare implementation suffixes
`uvm_analysis_imp_decl(_config)
`uvm_analysis_imp_decl(_data)
`uvm_analysis_imp_decl(_output)

class asic_scoreboard extends uvm_scoreboard;

    `uvm_component_utils(asic_scoreboard)

    // Analysis Ports
    uvm_analysis_imp_config #(asic_config_seq_item, asic_scoreboard) config_export;
    uvm_analysis_imp_data   #(asic_data_seq_item,   asic_scoreboard) data_export;
    uvm_analysis_imp_output #(asic_output_seq_item, asic_scoreboard) output_export;

    localparam realtime CLK_PERIOD_NS   = 50.0;
    localparam realtime PWM_SETTLE_NS   = (256.0 * 2.0 + 4.0) * CLK_PERIOD_NS; // 2 full PWM frames
    localparam realtime CTRL_SETTLE_NS  = 4.0 * CLK_PERIOD_NS;

    // Predicted Design State
    bit        mode;
    bit [1:0]  sel_regs[4];
    bit [7:0]  actuator_duty_cycles[4];
    bit        bank;
    bit        freeze;

    // Cycle-accurate PWM pulse measurement state
    realtime         mode_settle_time;
    realtime         freeze_settle_time;
    realtime         duty_settle_time[4];
    bit [3:0]        prev_pwm_out;
    bit              pwm_edge_valid[4];
    longint unsigned pwm_rise_cyc[4];

    // Statistics
    int num_config_transactions = 0;
    int num_data_transactions   = 0;
    int num_output_transactions = 0;
    int num_pwm_pulses_verified = 0;
    int num_sensor_checks       = 0;
    int num_mismatches          = 0;

    function new(string name = "asic_scoreboard", uvm_component parent = null);
        super.new(name, parent);
        config_export = new("config_export", this);
        data_export   = new("data_export", this);
        output_export = new("output_export", this);

        mode               = 1'b0;
        bank               = 1'b0;
        freeze             = 1'b0;
        mode_settle_time   = 0.0;
        freeze_settle_time = 0.0;
        prev_pwm_out       = 4'b0000;
        for (int i = 0; i < 4; i++) begin
            sel_regs[i]             = 2'b00;
            actuator_duty_cycles[i] = 8'h00;
            duty_settle_time[i]     = 0.0;
            pwm_edge_valid[i]       = 1'b0;
            pwm_rise_cyc[i]         = 0;
        end
    endfunction

    function void clear_pwm_tracking();
        for (int i = 0; i < 4; i++) begin
            pwm_edge_valid[i] = 1'b0;
        end
    endfunction

    // Capture configurations and update internal model
    virtual function void write_config(asic_config_seq_item item);
        num_config_transactions++;
        if (item.cfg_wr) begin
            sel_regs[item.lane_sel] = item.f_sel;
            `uvm_info("SCB_CFG", $sformatf("Model Config Update: Lane %0d f_sel=%0d", item.lane_sel, item.f_sel), UVM_HIGH)
        end
        if (item.mode_wr) begin
            if (mode !== item.mode_in) begin
                mode_settle_time = $realtime + CTRL_SETTLE_NS;
                clear_pwm_tracking();
            end
            mode = item.mode_in;
            `uvm_info("SCB_CFG", $sformatf("Model Mode Update: Mode=%0b", item.mode_in), UVM_HIGH)
        end
    endfunction

    // Capture data updates and update internal model
    virtual function void write_data(asic_data_seq_item item);
        num_data_transactions++;
        if (freeze !== item.freeze) begin
            freeze_settle_time = $realtime + CTRL_SETTLE_NS;
            clear_pwm_tracking();
            if (!item.freeze) begin
                for (int i = 0; i < 4; i++) begin
                    duty_settle_time[i] = $realtime + PWM_SETTLE_NS;
                end
            end
        end
        freeze = item.freeze;

        if (item.data_valid && !freeze) begin
            if (mode == 1'b0) begin
                actuator_duty_cycles[0] = item.digital_data[7:0];
                actuator_duty_cycles[1] = item.digital_data[15:8];
                actuator_duty_cycles[2] = item.digital_data[23:16];
                actuator_duty_cycles[3] = item.digital_data[31:24];
                bank = 1'b0;
                for (int i = 0; i < 4; i++) begin
                    duty_settle_time[i] = $realtime + PWM_SETTLE_NS;
                    pwm_edge_valid[i]   = 1'b0;
                end
                `uvm_info("SCB_DATA", $sformatf("Model Duty Update (Mode 4x4): D0=%0d D1=%0d D2=%0d D3=%0d",
                    actuator_duty_cycles[0], actuator_duty_cycles[1], actuator_duty_cycles[2], actuator_duty_cycles[3]), UVM_HIGH)
            end else begin
                if (bank == 1'b0) begin
                    actuator_duty_cycles[0] = item.digital_data[7:0];
                    actuator_duty_cycles[1] = item.digital_data[23:16];
                    bank = 1'b1;
                    duty_settle_time[0] = $realtime + CTRL_SETTLE_NS;
                    duty_settle_time[1] = $realtime + CTRL_SETTLE_NS;
                    duty_settle_time[2] = $realtime + PWM_SETTLE_NS;
                    duty_settle_time[3] = $realtime + PWM_SETTLE_NS;
                end else begin
                    actuator_duty_cycles[2] = item.digital_data[15:8];
                    actuator_duty_cycles[3] = item.digital_data[31:24];
                    bank = 1'b0;
                    duty_settle_time[2] = $realtime + CTRL_SETTLE_NS;
                    duty_settle_time[3] = $realtime + CTRL_SETTLE_NS;
                    duty_settle_time[0] = $realtime + PWM_SETTLE_NS;
                    duty_settle_time[1] = $realtime + PWM_SETTLE_NS;
                end
                clear_pwm_tracking();
            end
        end
    endfunction

    // Validate DUT outputs against internal model
    virtual function void write_output(asic_output_seq_item item);
        realtime now = $realtime;
        num_output_transactions++;

        // 1. Freeze validation: PWM outputs must be disabled after control settle
        if (freeze && (now >= freeze_settle_time)) begin
            if (item.pwm_out !== 4'b0000) begin
                `uvm_error("SCB_FAIL", $sformatf("Mismatch @ cyc %0d: Freeze active, but pwm_out=%b (Expected 4'b0000)", item.cycle_num, item.pwm_out))
                num_mismatches++;
            end
        end

        // 2. Sensor bus multiplicity validation per operating mode
        if ((now >= mode_settle_time) && !freeze && (item.sensor_sel !== 16'h0000)) begin
            int ones_cnt = $countones(item.sensor_sel);
            num_sensor_checks++;
            if (mode == 1'b0) begin
                if (ones_cnt != 4) begin
                    `uvm_error("SCB_FAIL", $sformatf("Mode 0 sensor_sel=0x%04h has %0d active bits (Expected 4)", item.sensor_sel, ones_cnt))
                    num_mismatches++;
                end
            end else begin
                if (ones_cnt != 2) begin
                    `uvm_error("SCB_FAIL", $sformatf("Mode 1 sensor_sel=0x%04h has %0d active bits (Expected 2)", item.sensor_sel, ones_cnt))
                    num_mismatches++;
                end
            end
        end

        // 3. Per-channel duty cycle & Mode-1 bank mask validation
        for (int i = 0; i < 4; i++) begin
            bit ch_active = (mode == 1'b0) ? 1'b1 : ((bank == 1'b0) ? (i < 2) : (i >= 2));

            if ((now >= mode_settle_time) && (now >= duty_settle_time[i]) && (now >= freeze_settle_time)) begin
                if (!freeze && (!ch_active || actuator_duty_cycles[i] == 8'd0)) begin
                    if (item.pwm_out[i] !== 1'b0) begin
                        `uvm_error("SCB_FAIL", $sformatf("Ch%0d mismatch @ cyc %0d: active=%0b duty=%0d but pwm_out[%0d]=1",
                            i, item.cycle_num, ch_active, actuator_duty_cycles[i], i))
                        num_mismatches++;
                    end
                end else if (!freeze && ch_active && actuator_duty_cycles[i] > 8'd0) begin
                    // Measure rising->falling high width
                    if (!prev_pwm_out[i] && item.pwm_out[i]) begin
                        pwm_rise_cyc[i]   = item.cycle_num;
                        pwm_edge_valid[i] = 1'b1;
                    end else if (prev_pwm_out[i] && !item.pwm_out[i] && pwm_edge_valid[i]) begin
                        longint unsigned high_cycles = item.cycle_num - pwm_rise_cyc[i];
                        pwm_edge_valid[i] = 1'b0;
                        num_pwm_pulses_verified++;
                        if (high_cycles != actuator_duty_cycles[i]) begin
                            `uvm_error("SCB_FAIL", $sformatf("PWM duty mismatch on Ch%0d @ cyc %0d: measured %0d cycles, expected %0d",
                                i, item.cycle_num, high_cycles, actuator_duty_cycles[i]))
                            num_mismatches++;
                        end
                    end
                end
            end else begin
                pwm_edge_valid[i] = 1'b0;
            end
        end

        prev_pwm_out = item.pwm_out;
    endfunction

    virtual function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        `uvm_info("SCB_REPORT", $sformatf("\n====================== SCOREBOARD SUMMARY ======================\nConfig Transactions Observed: %0d\nData Transactions Observed:   %0d\nOutput Transactions Checked:  %0d\nPWM Pulses Cycle-Verified:    %0d\nSensor Pattern Checks:        %0d\nVerification Failures/Errors: %0d\n================================================================",
            num_config_transactions, num_data_transactions, num_output_transactions,
            num_pwm_pulses_verified, num_sensor_checks, num_mismatches), UVM_LOW)
    endfunction

endclass

`endif // ASIC_SCOREBOARD_SV
