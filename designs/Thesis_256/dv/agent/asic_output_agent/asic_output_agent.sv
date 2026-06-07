// ========================================================================
// ASIC Output Agent (Passive Agent)
// ========================================================================
`ifndef ASIC_OUTPUT_AGENT_SV
`define ASIC_OUTPUT_AGENT_SV

class asic_output_agent extends uvm_agent;

    // Agent Components
    asic_output_monitor monitor;

    `uvm_component_utils(asic_output_agent)

    // Constructor
    function new(string name = "asic_output_agent", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    // Build Phase
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        
        // Output agent is always passive
        monitor = asic_output_monitor::type_id::create("monitor", this);
    endfunction

    // Connect Phase
    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
    endfunction

endclass

`endif // ASIC_OUTPUT_AGENT_SV
