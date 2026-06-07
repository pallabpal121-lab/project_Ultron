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

    `uvm_component_utils(asic_scoreboard)

    // Analysis Ports
    uvm_analysis_imp_config #(asic_config_seq_item, asic_scoreboard) config_export;
    uvm_analysis_imp_data   #(asic_data_seq_item,   asic_scoreboard) data_export;
    uvm_analysis_imp_output #(asic_output_seq_item, asic_scoreboard) output_export;

    // Predicted Design State
    bit        mode;
    bit [1:0]  sel_regs[4];
    bit [7:0]  actuator_duty_cycles[4];
    bit        bank;
    bit        freeze;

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
        mode   = 1'b0;
        bank   = 1'b0;
        freeze = 1'b0;
        for (int i = 0; i < 4; i++) begin
            sel_regs[i] = 2'b00;
            actuator_duty_cycles[i] = 8'h00;
        end
    endfunction

    // Capture configurations and update internal model
    virtual function void write_config(asic_config_seq_item item);
        num_config_transactions++;
        if (item.cfg_wr) begin
            sel_regs[item.lane_sel] = item.f_sel;
            `uvm_info("SCB_CFG", $sformatf("Model Config Update: Lane %0d frequency divider selector set to %0d", item.lane_sel, item.f_sel), UVM_HIGH)
        end
        if (item.mode_wr) begin
            mode = item.mode_in;
            `uvm_info("SCB_CFG", $sformatf("Model Mode Update: Mode set to %0b", item.mode_in), UVM_HIGH)
        end
    endfunction

    // Capture data updates and update internal model
    virtual function void write_data(asic_data_seq_item item);
        num_data_transactions++;
        freeze = item.freeze;
        
        if (item.data_valid && !freeze) begin
            if (mode == 1'b0) begin
                // Mode 0: 4x4 update all lanes simultaneously
                actuator_duty_cycles[0] = item.digital_data[7:0];
                actuator_duty_cycles[1] = item.digital_data[15:8];
                actuator_duty_cycles[2] = item.digital_data[23:16];
                actuator_duty_cycles[3] = item.digital_data[31:24];
                bank = 1'b0;
                `uvm_info("SCB_DATA", $sformatf("Model Duty Update (Mode 4x4): Duty0=%0d, Duty1=%0d, Duty2=%0d, Duty3=%0d", 
                    actuator_duty_cycles[0], actuator_duty_cycles[1], actuator_duty_cycles[2], actuator_duty_cycles[3]), UVM_HIGH)
            end else begin
                // Mode 1: 2x8 update via banked writes
                if (bank == 1'b0) begin
                    actuator_duty_cycles[0] = item.digital_data[7:0];
                    actuator_duty_cycles[1] = item.digital_data[23:16];
                    bank = 1'b1;
                    `uvm_info("SCB_DATA", $sformatf("Model Duty Update (Mode 2x8, Bank 0): Duty0=%0d, Duty1=%0d", 
                        actuator_duty_cycles[0], actuator_duty_cycles[1]), UVM_HIGH)
                end else begin
                    actuator_duty_cycles[2] = item.digital_data[15:8];
                    actuator_duty_cycles[3] = item.digital_data[31:24];
                    bank = 1'b0;
                    `uvm_info("SCB_DATA", $sformatf("Model Duty Update (Mode 2x8, Bank 1): Duty2=%0d, Duty3=%0d", 
                        actuator_duty_cycles[2], actuator_duty_cycles[3]), UVM_HIGH)
                end
            end
        end
    endfunction

    // Validate DUT outputs against internal model
    virtual function void write_output(asic_output_seq_item item);
        num_output_transactions++;
        `uvm_info("SCB_OUT", $sformatf("Model Checking Output: sensor_sel=0x%4h pwm_out=0x%1h", item.sensor_sel, item.pwm_out), UVM_HIGH)

        // 1. Freeze validation: PWM outputs must be completely disabled
        if (freeze) begin
            if (item.pwm_out !== 4'b0000) begin
                `uvm_error("SCB_FAIL", $sformatf("Mismatch: Freeze is active, but pwm_out is %b (Expected: 4'b0000)", item.pwm_out))
                num_mismatches++;
            end
        end

        // 2. Duty cycle 0 validation: PWM output channel must be continuously low
        for (int i = 0; i < 4; i++) begin
            if (actuator_duty_cycles[i] == 8'h00) begin
                if (item.pwm_out[i] !== 1'b0) begin
                    `uvm_error("SCB_FAIL", $sformatf("Mismatch: Actuator channel %0d duty cycle is 0, but pwm_out[%0d] is high!", i, i))
                    num_mismatches++;
                end
            end
        end
    endfunction

    // Final Report Phase
    virtual function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        `uvm_info("SCB_REPORT", $sformatf("\n====================== SCOREBOARD SUMMARY ======================\nConfig Transactions Observed: %0d\nData Transactions Observed:   %0d\nOutput Transactions Checked:  %0d\nVerification Failures/Errors: %0d\n================================================================",
            num_config_transactions, num_data_transactions, num_output_transactions, num_mismatches), UVM_LOW)
    endfunction

endclass

`endif // ASIC_SCOREBOARD_SV
