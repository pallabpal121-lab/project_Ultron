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

    // Custom constraints
    constraint c_data_dist {
        soft data_valid   dist {1'b1 := 30, 1'b0 := 70};
        soft freeze       dist {1'b1 := 5,  1'b0 := 95};
    }

endclass

`endif // ASIC_DATA_SEQ_ITEM_SV
