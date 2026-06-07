// ========================================================================
// ASIC Configuration Agent Package
// ========================================================================
`ifndef ASIC_CONFIG_AGENT_PKG_SV
`define ASIC_CONFIG_AGENT_PKG_SV

package asic_config_agent_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"

    `include "asic_config_seq_item.sv"
    `include "asic_config_sequencer.sv"
    `include "asic_config_driver.sv"
    `include "asic_config_monitor.sv"
    `include "asic_config_agent.sv"
    `include "asic_config_seq.sv"

endpackage

`endif // ASIC_CONFIG_AGENT_PKG_SV
