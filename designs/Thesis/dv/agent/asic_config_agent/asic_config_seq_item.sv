// ========================================================================
// ASIC Configuration Sequence Item
// ========================================================================
`ifndef ASIC_CONFIG_SEQ_ITEM_SV
`define ASIC_CONFIG_SEQ_ITEM_SV

class asic_config_seq_item extends uvm_sequence_item;
    
    // Randomizable transaction fields
    rand bit       cfg_wr;
    rand bit [1:0] lane_sel;
    rand bit [1:0] f_sel;
    rand bit       mode_wr;
    rand bit       mode_in;

    // UVM factory registration
    `uvm_object_utils_begin(asic_config_seq_item)
        `uvm_field_int(cfg_wr,    UVM_DEFAULT)
        `uvm_field_int(lane_sel,  UVM_DEFAULT)
        `uvm_field_int(f_sel,     UVM_DEFAULT)
        `uvm_field_int(mode_wr,   UVM_DEFAULT)
        `uvm_field_int(mode_in,   UVM_DEFAULT)
    `uvm_object_utils_end

    // Constructor
    function new(string name = "asic_config_seq_item");
        super.new(name);
    endfunction

    // Custom constraints if needed
    constraint c_cfg_write {
        // Soft constraint to allow writing cfg and mode separately or together
        soft cfg_wr   dist {1'b1 := 40, 1'b0 := 60};
        soft mode_wr  dist {1'b1 := 30, 1'b0 := 70};
    }

endclass

`endif // ASIC_CONFIG_SEQ_ITEM_SV
