// ========================================================================
// ASIC Output Sequence Item
// ========================================================================
`ifndef ASIC_OUTPUT_SEQ_ITEM_SV
`define ASIC_OUTPUT_SEQ_ITEM_SV

class asic_output_seq_item extends uvm_sequence_item;

    // Transaction fields
    bit [15:0]       sensor_sel;
    bit [3:0]        pwm_out;
    longint unsigned cycle_num;

    // UVM factory registration
    `uvm_object_utils_begin(asic_output_seq_item)
        `uvm_field_int(sensor_sel, UVM_DEFAULT)
        `uvm_field_int(pwm_out,    UVM_DEFAULT)
        `uvm_field_int(cycle_num,  UVM_DEFAULT)
    `uvm_object_utils_end

    // Constructor
    function new(string name = "asic_output_seq_item");
        super.new(name);
    endfunction

endclass

`endif // ASIC_OUTPUT_SEQ_ITEM_SV
