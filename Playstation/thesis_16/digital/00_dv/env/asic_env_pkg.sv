// ========================================================================
// ASIC Verification Environment Package
// ========================================================================
`ifndef ASIC_ENV_PKG_SV
`define ASIC_ENV_PKG_SV

package asic_env_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"

    // Import Agent Packages
    import asic_config_agent_pkg::*;
    import asic_data_agent_pkg::*;
    import asic_output_agent_pkg::*;

    // Include Environment Files
    `include "asic_env_cfg.sv"
    `include "asic_virtual_sequencer.sv"
    `include "asic_scoreboard.sv"
    `include "asic_coverage.sv"
    `include "asic_env.sv"

endpackage

`endif // ASIC_ENV_PKG_SV
