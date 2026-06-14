// ========================================================================
// ASIC Data Agent
// ========================================================================
`ifndef ASIC_DATA_AGENT_SV
`define ASIC_DATA_AGENT_SV

class asic_data_agent extends uvm_agent;

    // Agent Components
    asic_data_driver    driver;
    asic_data_monitor   monitor;
    asic_data_sequencer sequencer;

    `uvm_component_utils(asic_data_agent)

    // Constructor
    function new(string name = "asic_data_agent", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    // Build Phase
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        
        // Always build monitor
        monitor = asic_data_monitor::type_id::create("monitor", this);
        
        // Build driver and sequencer if active
        if (get_is_active() == UVM_ACTIVE) begin
            driver    = asic_data_driver::type_id::create("driver", this);
            sequencer = asic_data_sequencer::type_id::create("sequencer", this);
        end
    endfunction

    // Connect Phase
    virtual function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        if (get_is_active() == UVM_ACTIVE) begin
            driver.seq_item_port.connect(sequencer.seq_item_export);
        end
    endfunction

endclass

`endif // ASIC_DATA_AGENT_SV
