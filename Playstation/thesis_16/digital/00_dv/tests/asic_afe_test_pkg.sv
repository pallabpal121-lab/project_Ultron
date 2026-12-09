// ========================================================================
// Behavioral AFE/ADC UVM Test Package (Simulation Wrapper Only)
// ========================================================================
`ifndef ASIC_AFE_TEST_PKG_SV
`define ASIC_AFE_TEST_PKG_SV

package asic_afe_test_pkg;

    import uvm_pkg::*;
    `include "uvm_macros.svh"

    import asic_config_agent_pkg::*;
    import asic_data_agent_pkg::*;
    import asic_output_agent_pkg::*;
    import asic_env_pkg::*;
    import asic_test_pkg::*;

    `include "asic_behavioral_afe_test.sv"

endpackage

`endif // ASIC_AFE_TEST_PKG_SV
