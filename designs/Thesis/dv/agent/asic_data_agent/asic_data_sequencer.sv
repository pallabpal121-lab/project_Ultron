// ========================================================================
// ASIC Data Sequencer
// ========================================================================
`ifndef ASIC_DATA_SEQUENCER_SV
`define ASIC_DATA_SEQUENCER_SV

class asic_data_sequencer extends uvm_sequencer #(asic_data_seq_item);

    `uvm_component_utils(asic_data_sequencer)

    // Constructor
    function new(string name = "asic_data_sequencer", uvm_component parent = null);
        super.new(name, parent);
    endfunction

endclass

`endif // ASIC_DATA_SEQUENCER_SV
