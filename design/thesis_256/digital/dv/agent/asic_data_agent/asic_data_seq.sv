// ========================================================================
// ASIC Data Agent Sequences
// ========================================================================
`ifndef ASIC_DATA_SEQ_SV
`define ASIC_DATA_SEQ_SV

class asic_data_base_seq extends uvm_sequence #(asic_data_seq_item);

    `uvm_object_utils(asic_data_base_seq)

    function new(string name = "asic_data_base_seq");
        super.new(name);
    endfunction

endclass


// Sequence to write a single 128-bit data transaction
class asic_data_write_seq extends asic_data_base_seq;

    rand bit [127:0] wdata;

    `uvm_object_utils(asic_data_write_seq)

    function new(string name = "asic_data_write_seq");
        super.new(name);
    endfunction

    virtual task body();
        `uvm_info("DATA_SEQ", $sformatf("Executing data write sequence with data = 0x%0h", wdata), UVM_HIGH)
        
        // Assert valid data write
        `uvm_do_with(req, {
            data_valid   == 1'b1;
            digital_data == wdata;
            freeze       == 1'b0;
        })
        
        // Deassert data valid (idle cycle)
        `uvm_do_with(req, {
            data_valid   == 1'b0;
            freeze       == 1'b0;
        })
    endtask

endclass


// Sequence to toggle the freeze state
class asic_data_freeze_seq extends asic_data_base_seq;

    rand bit target_freeze;

    `uvm_object_utils(asic_data_freeze_seq)

    function new(string name = "asic_data_freeze_seq");
        super.new(name);
    endfunction

    virtual task body();
        `uvm_info("DATA_SEQ", $sformatf("Executing freeze sequence: freeze = %0b", target_freeze), UVM_HIGH)
        
        `uvm_do_with(req, {
            data_valid   == 1'b0;
            freeze       == target_freeze;
        })
    endtask

endclass

`endif // ASIC_DATA_SEQ_SV
