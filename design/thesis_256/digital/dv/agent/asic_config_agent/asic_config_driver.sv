// ========================================================================
// ASIC Configuration Driver
// ========================================================================
`ifndef ASIC_CONFIG_DRIVER_SV
`define ASIC_CONFIG_DRIVER_SV

class asic_config_driver extends uvm_driver #(asic_config_seq_item);

    // Virtual Interface
    virtual asic_if vif;

    `uvm_component_utils(asic_config_driver)

    // Constructor
    function new(string name = "asic_config_driver", uvm_component parent = null);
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
        @(vif.config_cb);
        vif.config_cb.cfg_wr   <= 1'b0;
        vif.config_cb.lane_sel <= 4'b0000;
        vif.config_cb.f_sel    <= 4'b0000;
        vif.config_cb.mode_wr  <= 1'b0;
        vif.config_cb.mode_in  <= 2'b00;

        // Main drive loop
        forever begin
            seq_item_port.get_next_item(req);
            drive_item(req);
            seq_item_port.item_done();
        end
    endtask

    // Drive task
    virtual task drive_item(asic_config_seq_item item);
        @(vif.config_cb);
        vif.config_cb.cfg_wr   <= item.cfg_wr;
        vif.config_cb.lane_sel <= item.lane_sel;
        vif.config_cb.f_sel    <= item.f_sel;
        vif.config_cb.mode_wr  <= item.mode_wr;
        vif.config_cb.mode_in  <= item.mode_in;
    endtask

endclass

`endif // ASIC_CONFIG_DRIVER_SV
