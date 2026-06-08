// ========================================================================
// ASIC Base UVM Test
// ========================================================================
`ifndef ASIC_BASE_TEST_SV
`define ASIC_BASE_TEST_SV

class asic_base_test extends uvm_test;

    // Environment and Config Handles
    asic_env     env;
    asic_env_cfg env_cfg;

    `uvm_component_utils(asic_base_test)

    // Constructor
    function new(string name = "asic_base_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    // Build Phase
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        // Setup testbench environment configuration
        env_cfg = asic_env_cfg::type_id::create("env_cfg");
        env_cfg.config_agent_active = UVM_ACTIVE;
        env_cfg.data_agent_active   = UVM_ACTIVE;
        env_cfg.has_scoreboard      = 1'b1;

        // Store config object in Database
        uvm_config_db#(asic_env_cfg)::set(this, "env", "cfg", env_cfg);

        // Instantiate environment
        env = asic_env::type_id::create("env", this);
    endfunction

    // End of Elaboration Phase
    virtual function void end_of_elaboration_phase(uvm_phase phase);
        super.end_of_elaboration_phase(phase);
        
        // Print the active testbench topology for debug purposes
        `uvm_info("BASE_TEST", "Printing verification environment topology...", UVM_LOW)
        uvm_top.print_topology();
    endfunction

    // Run Phase (objections raised by subclasses)
    virtual task run_phase(uvm_phase phase);
        super.run_phase(phase);
    endtask

endclass

`endif // ASIC_BASE_TEST_SV
