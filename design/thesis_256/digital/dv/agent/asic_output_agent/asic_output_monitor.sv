// ========================================================================
// ASIC Output Monitor
// ========================================================================
`ifndef ASIC_OUTPUT_MONITOR_SV
`define ASIC_OUTPUT_MONITOR_SV

class asic_output_monitor extends uvm_monitor;

    // Virtual Interface
    virtual asic_if vif;

    // Analysis Port
    uvm_analysis_port #(asic_output_seq_item) ap;

    `uvm_component_utils(asic_output_monitor)

    // Constructor
    function new(string name = "asic_output_monitor", uvm_component parent = null);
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
        logic [255:0] prev_sensor_sel = '0;
        logic [15:0]  prev_pwm_out    = '0;
        
        // Wait for reset release before starting monitors to avoid sampling garbage
        wait(vif.rst === 1'b0);
        
        forever begin
            @(posedge vif.clk_pwm);
            // Sample on any changes in design outputs
            if (vif.sensor_sel !== prev_sensor_sel || 
                vif.pwm_out    !== prev_pwm_out) begin
                
                asic_output_seq_item item = asic_output_seq_item::type_id::create("item");
                item.sensor_sel = vif.sensor_sel;
                item.pwm_out    = vif.pwm_out;
                
                ap.write(item);
                prev_sensor_sel = vif.sensor_sel;
                prev_pwm_out    = vif.pwm_out;
                
                `uvm_info("OUT_MON", $sformatf("Observed Output: sensor_sel=0x%0h pwm_out=0x%0h",
                    item.sensor_sel, item.pwm_out), UVM_HIGH)
            end
        end
    endtask

endclass

`endif // ASIC_OUTPUT_MONITOR_SV
