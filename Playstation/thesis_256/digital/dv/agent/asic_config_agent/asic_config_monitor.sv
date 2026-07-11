// ========================================================================
// ASIC Configuration Monitor
// ========================================================================
`ifndef ASIC_CONFIG_MONITOR_SV
`define ASIC_CONFIG_MONITOR_SV

class asic_config_monitor extends uvm_monitor;

    // Virtual Interface
    virtual asic_if vif;

    // Analysis Port
    uvm_analysis_port #(asic_config_seq_item) ap;

    `uvm_component_utils(asic_config_monitor)

    // Constructor
    function new(string name = "asic_config_monitor", uvm_component parent = null);
        super.new(name, parent);
        ap = new("ap", this);
    endfunction

    // Build Phase
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual asic_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal("MON_NO_VIF", {"virtual interface must be set for: ", get_full_name(), ".vif"})
        end
    endfunction

    // Run Phase
    virtual task run_phase(uvm_phase phase);
        // Wait for reset release before starting monitor to avoid sampling garbage
        wait(vif.rst === 1'b0);
        
        forever begin
            @(vif.monitor_cb);
            // Sample on any write transaction
            if (vif.monitor_cb.cfg_wr === 1'b1 || vif.monitor_cb.mode_wr === 1'b1) begin
                asic_config_seq_item item = asic_config_seq_item::type_id::create("item");
                item.cfg_wr   = vif.monitor_cb.cfg_wr;
                item.lane_sel = vif.monitor_cb.lane_sel;
                item.f_sel    = vif.monitor_cb.f_sel;
                item.mode_wr  = vif.monitor_cb.mode_wr;
                item.mode_in  = vif.monitor_cb.mode_in;
                
                ap.write(item);
                `uvm_info("CFG_MON", $sformatf("Observed Config: cfg_wr=%0b lane_sel=%0d f_sel=%0d mode_wr=%0b mode_in=%0d",
                    item.cfg_wr, item.lane_sel, item.f_sel, item.mode_wr, item.mode_in), UVM_HIGH)
            end
        end
    endtask

endclass

`endif // ASIC_CONFIG_MONITOR_SV
