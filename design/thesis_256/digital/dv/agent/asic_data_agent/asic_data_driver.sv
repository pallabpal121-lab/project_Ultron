// ========================================================================
// ASIC Data Driver
// ========================================================================
`ifndef ASIC_DATA_DRIVER_SV
`define ASIC_DATA_DRIVER_SV

class asic_data_driver extends uvm_driver #(asic_data_seq_item);

    // Virtual Interface
    virtual asic_if vif;

    `uvm_component_utils(asic_data_driver)

    // Constructor
    function new(string name = "asic_data_driver", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    // Build Phase
    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual asic_if)::get(this, "", "vif", vif)) begin
            `uvm_fatal("DRV_NO_VIF", {"virtual interface must be set for: ", get_full_name(), ".vif"})
        end
    endfunction

    // Run Phase
    virtual task run_phase(uvm_phase phase);
        // Reset/Initialize signals
        @(vif.data_cb);
        vif.data_cb.data_valid   <= 1'b0;
        vif.data_cb.digital_data <= 128'h0;
        vif.data_cb.freeze       <= 1'b0;

        // Main drive loop
        forever begin
            seq_item_port.get_next_item(req);
            drive_item(req);
            seq_item_port.item_done();
        end
    endtask

    // Drive task
    virtual task drive_item(asic_data_seq_item item);
        @(vif.data_cb);
        vif.data_cb.data_valid   <= item.data_valid;
        vif.data_cb.digital_data <= item.digital_data;
        vif.data_cb.freeze       <= item.freeze;
    endtask

endclass

`endif // ASIC_DATA_DRIVER_SV
