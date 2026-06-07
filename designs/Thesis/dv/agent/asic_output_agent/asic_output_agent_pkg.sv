// ========================================================================
// ASIC Output Agent Package
// ========================================================================
`ifndef ASIC_OUTPUT_AGENT_PKG_SV
`define ASIC_OUTPUT_AGENT_PKG_SV

package asic_output_agent_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"

    `include "asic_output_seq_item.sv"
    `include "asic_output_monitor.sv"
    `include "asic_output_agent.sv"

endpackage

`endif // ASIC_OUTPUT_AGENT_PKG_SV
