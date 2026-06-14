// ========================================================================
// ASIC Configuration Sequences
// ========================================================================
`ifndef ASIC_CONFIG_SEQ_SV
`define ASIC_CONFIG_SEQ_SV

// Base Configuration Sequence
class asic_config_base_seq extends uvm_sequence #(asic_config_seq_item);

    `uvm_object_utils(asic_config_base_seq)

    function new(string name = "asic_config_base_seq");
        super.new(name);
    endfunction

    // Helper task to wait for reset to drop
    task wait_for_reset();
        // Reset check can be handled by checking virtual interface
        // but virtual interface is typically accessed through driver/sequencer config
    endtask

endclass


// Sequence to configure a specific lane division tap
class asic_config_write_seq extends asic_config_base_seq;

    rand bit [3:0] target_lane;
    rand bit [3:0] target_f_sel;

    `uvm_object_utils(asic_config_write_seq)

    function new(string name = "asic_config_write_seq");
        super.new(name);
    endfunction

    virtual task body();
        `uvm_info("CFG_SEQ", $sformatf("Executing config sequence for lane %0d with f_sel %0d", target_lane, target_f_sel), UVM_HIGH)
        
        // Assert write control
        `uvm_do_with(req, {
            cfg_wr   == 1'b1;
            lane_sel == target_lane;
            f_sel    == target_f_sel;
            mode_wr  == 1'b0;
        })
        
        // Deassert write control (return to idle)
        `uvm_do_with(req, {
            cfg_wr   == 1'b0;
            mode_wr  == 1'b0;
        })
    endtask

endclass


// Sequence to configure the operational mode
class asic_mode_write_seq extends asic_config_base_seq;

    rand bit [1:0] target_mode;

    `uvm_object_utils(asic_mode_write_seq)

    function new(string name = "asic_mode_write_seq");
        super.new(name);
    endfunction

    virtual task body();
        `uvm_info("CFG_SEQ", $sformatf("Executing mode configuration sequence with mode = %0b", target_mode), UVM_HIGH)
        
        // Assert mode write control
        `uvm_do_with(req, {
            cfg_wr   == 1'b0;
            mode_wr  == 1'b1;
            mode_in  == target_mode;
        })
        
        // Deassert write control
        `uvm_do_with(req, {
            cfg_wr   == 1'b0;
            mode_wr  == 1'b0;
        })
    endtask

endclass

`endif // ASIC_CONFIG_SEQ_SV
