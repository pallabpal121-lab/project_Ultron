// ========================================================================
// ASIC Data Sequence Item
// ========================================================================
`ifndef ASIC_DATA_SEQ_ITEM_SV
`define ASIC_DATA_SEQ_ITEM_SV

class asic_data_seq_item extends uvm_sequence_item;

    // Randomizable transaction fields
    rand bit         data_valid;
    rand bit [127:0] digital_data;
    rand bit         freeze;

    // UVM factory registration
    `uvm_object_utils_begin(asic_data_seq_item)
        `uvm_field_int(data_valid,   UVM_DEFAULT)
        `uvm_field_int(digital_data, UVM_DEFAULT)
        `uvm_field_int(freeze,       UVM_DEFAULT)
    `uvm_object_utils_end

    // Constructor
    function new(string name = "asic_data_seq_item");
        super.new(name);
    endfunction

    // No default constraints needed as sequences manage fields explicitly

endclass

`endif // ASIC_DATA_SEQ_ITEM_SV
