// ========================================================================
// ASIC Verification Environment
// ========================================================================
`ifndef ASIC_ENV_SV
`define ASIC_ENV_SV

class asic_env extends uvm_env;

    // Config Object
    asic_env_cfg cfg;

    // Environment Components
    asic_config_agent      config_agent;
    asic_data_agent        data_agent;
    asic_output_agent      output_agent;
    asic_scoreboard        scoreboard;
    asic_virtual_sequencer virtual_sequencer;
    asic_coverage          coverage_collector;

    `uvm_component_utils(asic_env)

    // Constructor
    function new(string name = "asic_env", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    // Build Phase
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        // Retrieve or create environment configurations
        if (!uvm_config_db#(asic_env_cfg)::get(this, "", "cfg", cfg)) begin
            `uvm_info("ENV_CFG", "No env configuration found in DB. Creating a default config object.", UVM_MEDIUM)
            cfg = asic_env_cfg::type_id::create("cfg");
        end

        // Pass individual agent configurations down to agents
        uvm_config_db#(uvm_active_passive_enum)::set(this, "config_agent", "is_active", cfg.config_agent_active);
        uvm_config_db#(uvm_active_passive_enum)::set(this, "data_agent",   "is_active", cfg.data_agent_active);

        // Instantiate agents
        config_agent = asic_config_agent::type_id::create("config_agent", this);
        data_agent   = asic_data_agent::type_id::create("data_agent", this);
        output_agent = asic_output_agent::type_id::create("output_agent", this);

        // Instantiate virtual sequencer
        virtual_sequencer = asic_virtual_sequencer::type_id::create("virtual_sequencer", this);

        // Instantiate scoreboard if enabled
        if (cfg.has_scoreboard) begin
            scoreboard = asic_scoreboard::type_id::create("scoreboard", this);
        end

        // Instantiate functional coverage collector
        coverage_collector = asic_coverage::type_id::create("coverage_collector", this);
    endfunction

    // Connect Phase
    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        // Connect sub-sequencers to virtual sequencer
        if (cfg.config_agent_active == UVM_ACTIVE) begin
            virtual_sequencer.config_seqr = config_agent.sequencer;
        end
        if (cfg.data_agent_active == UVM_ACTIVE) begin
            virtual_sequencer.data_seqr = data_agent.sequencer;
        end

        // Connect monitors to scoreboard exports
        if (cfg.has_scoreboard) begin
            config_agent.monitor.ap.connect(scoreboard.config_export);
            data_agent.monitor.ap.connect(scoreboard.data_export);
            output_agent.monitor.ap.connect(scoreboard.output_export);
        end

        // Connect monitors to functional coverage exports
        config_agent.monitor.ap.connect(coverage_collector.cfg_export);
        data_agent.monitor.ap.connect(coverage_collector.data_export);
        output_agent.monitor.ap.connect(coverage_collector.out_export);
    endfunction

endclass

`endif // ASIC_ENV_SV
