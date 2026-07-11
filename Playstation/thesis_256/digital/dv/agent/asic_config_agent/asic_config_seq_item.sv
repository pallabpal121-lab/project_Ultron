// ========================================================================
// ASIC Configuration Sequence Item
// ========================================================================
`ifndef ASIC_CONFIG_SEQ_ITEM_SV
`define ASIC_CONFIG_SEQ_ITEM_SV

class asic_config_seq_item extends uvm_sequence_item;
    
    // Randomizable transaction fields
    rand bit       cfg_wr;
    rand bit [3:0] lane_sel;
    rand bit [3:0] f_sel;
    rand bit       mode_wr;
    rand bit [1:0] mode_in;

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

    // No default constraints needed as sequences manage fields explicitly

endclass

`endif // ASIC_CONFIG_SEQ_ITEM_SV
