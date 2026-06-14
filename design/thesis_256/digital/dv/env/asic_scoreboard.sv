// ========================================================================
// ASIC Scoreboard
// ========================================================================
`ifndef ASIC_SCOREBOARD_SV
`define ASIC_SCOREBOARD_SV

// Declare implementation suffixes
`uvm_analysis_imp_decl(_config)
`uvm_analysis_imp_decl(_data)
`uvm_analysis_imp_decl(_output)

class asic_scoreboard extends uvm_scoreboard;
    localparam int NUM_LANES     = 16;
    localparam int NUM_ACTUATORS = 16;
    localparam int DATA_WIDTH    = 8;
    localparam int NUM_SENSORS   = 256;

    `uvm_component_utils(asic_scoreboard)

    // Analysis Ports
    uvm_analysis_imp_config #(asic_config_seq_item, asic_scoreboard) config_export;
    uvm_analysis_imp_data   #(asic_data_seq_item,   asic_scoreboard) data_export;
    uvm_analysis_imp_output #(asic_output_seq_item, asic_scoreboard) output_export;

    // Predicted Design State
    bit [1:0] mode;
    bit [3:0] sel_regs[NUM_LANES];
    bit [DATA_WIDTH-1:0] actuator_duty_cycles[NUM_ACTUATORS];
    bit [2:0] bank;
    bit       freeze;
    bit [3:0] mode_seen;
    bit [3:0] fsel_seen;
    bit [1:0] freeze_seen;
    bit       pwm_activity_seen;
    bit       sensor_activity_seen;

    // Statistics
    int num_config_transactions = 0;
    int num_data_transactions   = 0;
    int num_output_transactions = 0;
    int num_mismatches          = 0;

    // Constructor
    function new(string name = "asic_scoreboard", uvm_component parent = null);
        super.new(name, parent);
        config_export = new("config_export", this);
        data_export   = new("data_export", this);
        output_export = new("output_export", this);
        
        // Reset states
        mode   = 2'b00;
        bank   = 3'b000;
        freeze = 1'b0;
        mode_seen = 4'b0001;
        fsel_seen = 4'b0000;
        freeze_seen = 2'b01;
        pwm_activity_seen = 1'b0;
        sensor_activity_seen = 1'b0;
        for (int i = 0; i < NUM_LANES; i++) begin
            sel_regs[i] = 4'b0000;
        end
        for (int i = 0; i < NUM_ACTUATORS; i++) begin
            actuator_duty_cycles[i] = 8'h00;
        end
    endfunction

    // Capture configurations and update internal model
    virtual function void write_config(asic_config_seq_item item);
        num_config_transactions++;
        if (item.cfg_wr) begin
            sel_regs[item.lane_sel] = item.f_sel;
            if (item.f_sel inside {[4'd0:4'd3]}) begin
                fsel_seen[item.f_sel[1:0]] = 1'b1;
            end
            `uvm_info("SCB_CFG", $sformatf("Model Config Update: Lane %0d frequency divider selector set to %0d", item.lane_sel, item.f_sel), UVM_HIGH)
        end
        if (item.mode_wr) begin
            mode = item.mode_in;
            mode_seen[item.mode_in] = 1'b1;
            `uvm_info("SCB_CFG", $sformatf("Model Mode Update: Mode set to %0d", item.mode_in), UVM_HIGH)
        end
    endfunction

    // Capture data updates and update internal model
    virtual function void write_data(asic_data_seq_item item);
        int base_idx;
        int words_per_update;

        num_data_transactions++;
        freeze = item.freeze;
        freeze_seen[item.freeze] = 1'b1;
        
        if (item.data_valid && !freeze) begin
            case (mode)
                2'd0: begin
                    for (int i = 0; i < NUM_ACTUATORS; i++) begin
                        actuator_duty_cycles[i] = item.digital_data[i*DATA_WIDTH +: DATA_WIDTH];
                    end
                    bank = 3'd0;
                end
                2'd1: begin
                    base_idx = (bank[0] == 1'b0) ? 0 : 8;
                    words_per_update = 8;
                    for (int i = 0; i < words_per_update; i++) begin
                        actuator_duty_cycles[base_idx + i] = item.digital_data[i*DATA_WIDTH +: DATA_WIDTH];
                    end
                    bank = (bank[0] == 1'b0) ? 3'd1 : 3'd0;
                end
                2'd2: begin
                    base_idx = bank[1:0] * 4;
                    words_per_update = 4;
                    for (int i = 0; i < words_per_update; i++) begin
                        actuator_duty_cycles[base_idx + i] = item.digital_data[i*DATA_WIDTH +: DATA_WIDTH];
                    end
                    bank = (bank == 3'd3) ? 3'd0 : (bank + 3'd1);
                end
                default: begin
                    base_idx = bank * 2;
                    words_per_update = 2;
                    for (int i = 0; i < words_per_update; i++) begin
                        actuator_duty_cycles[base_idx + i] = item.digital_data[i*DATA_WIDTH +: DATA_WIDTH];
                    end
                    bank = (bank == 3'd7) ? 3'd0 : (bank + 3'd1);
                end
            endcase

            `uvm_info("SCB_DATA", $sformatf("Model Duty Update: mode=%0d bank=%0d data=0x%0h",
                mode, bank, item.digital_data), UVM_HIGH)
        end
    endfunction

    // Validate DUT outputs against internal model
    virtual function void write_output(asic_output_seq_item item);
        bit [NUM_ACTUATORS-1:0] active_mask;
        int sensor_hotcount;

        num_output_transactions++;
        `uvm_info("SCB_OUT", $sformatf("Model Checking Output: sensor_sel=0x%0h pwm_out=0x%0h", item.sensor_sel, item.pwm_out), UVM_HIGH)

        active_mask = expected_active_mask(mode, bank);
        if (item.pwm_out != '0) begin
            pwm_activity_seen = 1'b1;
        end
        if (item.sensor_sel != '0) begin
            sensor_activity_seen = 1'b1;
        end

        // 1. Freeze validation: PWM outputs must be completely disabled
        if (freeze) begin
            if (item.pwm_out !== {NUM_ACTUATORS{1'b0}}) begin
                `uvm_error("SCB_FAIL", $sformatf("Mismatch: Freeze is active, but pwm_out is %b", item.pwm_out))
                num_mismatches++;
            end
        end else if ((item.pwm_out & ~active_mask) != '0) begin
            `uvm_error("SCB_FAIL", $sformatf("Mismatch: Inactive PWM channels toggled. active_mask=%h pwm_out=%h", active_mask, item.pwm_out))
            num_mismatches++;
        end

        // 2. Duty cycle 0 validation: PWM output channel must be continuously low
        for (int i = 0; i < NUM_ACTUATORS; i++) begin
            if (actuator_duty_cycles[i] == 8'h00) begin
                if (item.pwm_out[i] !== 1'b0) begin
                    `uvm_error("SCB_FAIL", $sformatf("Mismatch: Actuator channel %0d duty cycle is 0, but pwm_out[%0d] is high!", i, i))
                    num_mismatches++;
                end
            end
        end

        if (!has_unknown_256(item.sensor_sel) && (item.sensor_sel != '0)) begin
            sensor_hotcount = count_ones_256(item.sensor_sel);
            if (sensor_hotcount != expected_sensor_hotcount(mode)) begin
                `uvm_error("SCB_FAIL", $sformatf("Mismatch: sensor_sel hotcount=%0d expected=%0d for mode=%0d",
                    sensor_hotcount, expected_sensor_hotcount(mode), mode))
                num_mismatches++;
            end
        end
    endfunction

    function automatic bit [NUM_ACTUATORS-1:0] expected_active_mask(input bit [1:0] mode_value, input bit [2:0] bank_value);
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
    endfunction

    function automatic int expected_sensor_hotcount(input bit [1:0] mode_value);
        case (mode_value)
            2'd0: expected_sensor_hotcount = 16;
            2'd1: expected_sensor_hotcount = 8;
            2'd2: expected_sensor_hotcount = 4;
            default: expected_sensor_hotcount = 2;
        endcase
    endfunction

    function automatic int count_ones_256(input logic [NUM_SENSORS-1:0] value);
        count_ones_256 = 0;
        for (int i = 0; i < NUM_SENSORS; i++) begin
            count_ones_256 += value[i];
        end
    endfunction

    function automatic bit has_unknown_256(input logic [NUM_SENSORS-1:0] value);
        has_unknown_256 = (^value === 1'bx);
    endfunction

    // Final Report Phase
    virtual function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        `uvm_info("SCB_REPORT", $sformatf("\n====================== SCOREBOARD SUMMARY ======================\nConfig Transactions Observed: %0d\nData Transactions Observed:   %0d\nOutput Transactions Checked:  %0d\nVerification Failures/Errors: %0d\nMode Coverage:                %b\nf_sel Coverage:               %b\nFreeze Coverage:              %b\nPWM Activity Seen:            %0b\nSensor Activity Seen:         %0b\n================================================================",
            num_config_transactions, num_data_transactions, num_output_transactions, num_mismatches,
            mode_seen, fsel_seen, freeze_seen, pwm_activity_seen, sensor_activity_seen), UVM_LOW)
    endfunction

endclass

`endif // ASIC_SCOREBOARD_SV
