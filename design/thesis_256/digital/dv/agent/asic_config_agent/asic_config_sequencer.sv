// ========================================================================
// ASIC Configuration Sequencer
// ========================================================================
`ifndef ASIC_CONFIG_SEQUENCER_SV
`define ASIC_CONFIG_SEQUENCER_SV

class asic_config_sequencer extends uvm_sequencer #(asic_config_seq_item);

    `uvm_component_utils(asic_config_sequencer)

    // Constructor
    function new(string name = "asic_config_sequencer", uvm_component parent = null);
        super.new(name, parent);
    endfunction

endclass

`endif // ASIC_CONFIG_SEQUENCER_SV
