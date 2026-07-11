// ========================================================================
// ASIC Data Monitor
// ========================================================================
`ifndef ASIC_DATA_MONITOR_SV
`define ASIC_DATA_MONITOR_SV

class asic_data_monitor extends uvm_monitor;

    // Virtual Interface
    virtual asic_if vif;

    // Analysis Port
    uvm_analysis_port #(asic_data_seq_item) ap;

    `uvm_component_utils(asic_data_monitor)

    // Constructor
    function new(string name = "asic_data_monitor", uvm_component parent = null);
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
        bit prev_freeze = 1'b0;
        
        // Wait for reset release before starting monitor to avoid sampling garbage
        wait(vif.rst === 1'b0);
        
        forever begin
            @(vif.monitor_cb);
            // Sample on valid data or freeze change
            if (vif.monitor_cb.data_valid === 1'b1 || vif.monitor_cb.freeze !== prev_freeze) begin
                asic_data_seq_item item = asic_data_seq_item::type_id::create("item");
                item.data_valid   = vif.monitor_cb.data_valid;
                item.digital_data = vif.monitor_cb.digital_data;
                item.freeze       = vif.monitor_cb.freeze;
                
                ap.write(item);
                prev_freeze = vif.monitor_cb.freeze;
                `uvm_info("DATA_MON", $sformatf("Observed Data: data_valid=%0b digital_data=0x%0h freeze=%0b",
                    item.data_valid, item.digital_data, item.freeze), UVM_HIGH)
            end
        end
    endtask

endclass

`endif // ASIC_DATA_MONITOR_SV
