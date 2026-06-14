// ========================================================================
// ASIC Virtual Sequencer
// ========================================================================
`ifndef ASIC_VIRTUAL_SEQUENCER_SV
`define ASIC_VIRTUAL_SEQUENCER_SV

class asic_virtual_sequencer extends uvm_sequencer;

    // Sub-sequencer Handles
    asic_config_sequencer config_seqr;
    asic_data_sequencer   data_seqr;

    `uvm_component_utils(asic_virtual_sequencer)

    // Constructor
    function new(string name = "asic_virtual_sequencer", uvm_component parent = null);
        super.new(name, parent);
    endfunction

endclass

`endif // ASIC_VIRTUAL_SEQUENCER_SV
