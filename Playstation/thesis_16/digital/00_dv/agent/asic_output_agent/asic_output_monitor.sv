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
        bit [15:0]       prev_sensor_sel = 16'h0;
        bit [3:0]        prev_pwm_out    = 4'h0;
        longint unsigned cycle_count     = 0;

        // Wait for reset release before starting monitors to avoid sampling garbage
        wait(vif.rst === 1'b0);

        forever begin
            @(vif.monitor_cb);
            cycle_count++;
            // Sample on any output transition or every 256-cycle PWM frame boundary
            if (vif.monitor_cb.sensor_sel !== prev_sensor_sel ||
                vif.monitor_cb.pwm_out    !== prev_pwm_out    ||
                (cycle_count % 256) == 0) begin

                asic_output_seq_item item = asic_output_seq_item::type_id::create("item");
                item.sensor_sel = vif.monitor_cb.sensor_sel;
                item.pwm_out    = vif.monitor_cb.pwm_out;
                item.cycle_num  = cycle_count;

                ap.write(item);
                prev_sensor_sel = vif.monitor_cb.sensor_sel;
                prev_pwm_out    = vif.monitor_cb.pwm_out;

                `uvm_info("OUT_MON", $sformatf("Observed Output (cyc %0d): sensor_sel=0x%4h pwm_out=0x%1h",
                    item.cycle_num, item.sensor_sel, item.pwm_out), UVM_HIGH)
            end
        end
    endtask

endclass

`endif // ASIC_OUTPUT_MONITOR_SV
