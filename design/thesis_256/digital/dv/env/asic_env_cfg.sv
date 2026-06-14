// ========================================================================
// ASIC Verification Environment Configuration
// ========================================================================
`ifndef ASIC_ENV_CFG_SV
`define ASIC_ENV_CFG_SV

class asic_env_cfg extends uvm_object;

    // Agent configuration controls
    uvm_active_passive_enum config_agent_active = UVM_ACTIVE;
    uvm_active_passive_enum data_agent_active   = UVM_ACTIVE;
    
    // Enable scoreboard
    bit has_scoreboard = 1'b1;

    `uvm_object_utils_begin(asic_env_cfg)
        `uvm_field_enum(uvm_active_passive_enum, config_agent_active, UVM_DEFAULT)
        `uvm_field_enum(uvm_active_passive_enum, data_agent_active,   UVM_DEFAULT)
        `uvm_field_int(has_scoreboard,                               UVM_DEFAULT)
    `uvm_object_utils_end

    // Constructor
    function new(string name = "asic_env_cfg");
        super.new(name);
    endfunction

endclass

`endif // ASIC_ENV_CFG_SV
