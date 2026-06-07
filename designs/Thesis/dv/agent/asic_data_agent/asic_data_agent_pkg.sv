// ========================================================================
// ASIC Data Agent Package
// ========================================================================
`ifndef ASIC_DATA_AGENT_PKG_SV
`define ASIC_DATA_AGENT_PKG_SV

package asic_data_agent_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"

    `include "asic_data_seq_item.sv"
    `include "asic_data_sequencer.sv"
    `include "asic_data_driver.sv"
    `include "asic_data_monitor.sv"
    `include "asic_data_agent.sv"
    `include "asic_data_seq.sv"

endpackage

`endif // ASIC_DATA_AGENT_PKG_SV
