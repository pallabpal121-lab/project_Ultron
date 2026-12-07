// ========================================================================
// ASIC Verification Test Package
// ========================================================================
`ifndef ASIC_TEST_PKG_SV
`define ASIC_TEST_PKG_SV

package asic_test_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"

    // Import agents and environment packages
    import asic_config_agent_pkg::*;
    import asic_data_agent_pkg::*;
    import asic_output_agent_pkg::*;
    import asic_env_pkg::*;

    // Include Virtual Sequences (relative path to seq/ directory)
    `include "../seq/asic_virtual_seq.sv"

    // Include Tests
    `include "asic_base_test.sv"
    `include "asic_default_test.sv"
    `include "asic_full_regression_test.sv"

endpackage

`endif // ASIC_TEST_PKG_SV
