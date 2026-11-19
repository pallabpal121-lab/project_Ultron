// ========================================================================
// ASIC Functional Coverage Collector (UVM Subscriber)
// ========================================================================
`ifndef ASIC_COVERAGE_SV
`define ASIC_COVERAGE_SV

class asic_coverage extends uvm_component;

    `uvm_component_utils(asic_coverage)

    // Analysis exports for transaction streams
    `uvm_analysis_imp_decl(_cov_cfg)
    `uvm_analysis_imp_decl(_cov_data)
    `uvm_analysis_imp_decl(_cov_out)

    uvm_analysis_imp_cov_cfg  #(asic_config_seq_item, asic_coverage) cfg_export;
    uvm_analysis_imp_cov_data #(asic_data_seq_item,   asic_coverage) data_export;
    uvm_analysis_imp_cov_out  #(asic_output_seq_item, asic_coverage) out_export;

    // Transaction holders for sampling
    asic_config_seq_item cov_cfg_item;
    asic_data_seq_item   cov_data_item;
    asic_output_seq_item cov_out_item;

    bit current_mode;
    bit current_freeze;

    // --------------------------------------------------------------------
    // Functional Covergroup: Configuration Interface
    // --------------------------------------------------------------------
    covergroup cfg_cg;
        option.per_instance = 1;
        option.name = "cg_asic_configuration";

        cp_cfg_wr: coverpoint cov_cfg_item.cfg_wr {
            bins write_enabled  = {1'b1};
            bins write_disabled = {1'b0};
        }

        cp_lane_sel: coverpoint cov_cfg_item.lane_sel {
            bins lane0 = {2'b00};
            bins lane1 = {2'b01};
            bins lane2 = {2'b10};
            bins lane3 = {2'b11};
        }

        cp_f_sel: coverpoint cov_cfg_item.f_sel {
            bins div2  = {2'b00};
            bins div4  = {2'b01};
            bins div8  = {2'b10};
            bins div16 = {2'b11};
        }

        cp_mode_wr: coverpoint cov_cfg_item.mode_wr {
            bins mode_write_en = {1'b1};
            bins mode_write_dis = {1'b0};
        }

        cp_mode_in: coverpoint cov_cfg_item.mode_in {
            bins mode_0_4x4 = {1'b0};
            bins mode_1_2x8 = {1'b1};
        }

        // Cross coverage: All frequency divider ratios tested on all four clock lanes
        cross_lane_x_fdiv: cross cp_lane_sel, cp_f_sel;

        // Cross coverage: Configuration writes across different modes
        cross_lane_x_mode: cross cp_lane_sel, cp_mode_in;
    endgroup

    // --------------------------------------------------------------------
    // Functional Covergroup: Datapath and Freeze Control
    // --------------------------------------------------------------------
    covergroup data_cg;
        option.per_instance = 1;
        option.name = "cg_asic_datapath";

        cp_data_valid: coverpoint cov_data_item.data_valid {
            bins valid_asserted   = {1'b1};
            bins valid_deasserted = {1'b0};
        }

        cp_freeze: coverpoint cov_data_item.freeze {
            bins normal_operation = {1'b0};
            bins freeze_active    = {1'b1};
        }

        // Cross coverage: Data updates during freeze vs normal operation
        cross_valid_x_freeze: cross cp_data_valid, cp_freeze;
    endgroup

    // --------------------------------------------------------------------
    // Functional Covergroup: Output Sensor Addressing & PWM Actuators
    // --------------------------------------------------------------------
    covergroup out_cg;
        option.per_instance = 1;
        option.name = "cg_asic_outputs";

        cp_sensor_sel: coverpoint cov_out_item.sensor_sel {
            bins s0  = {16'h0001};
            bins s1  = {16'h0002};
            bins s2  = {16'h0004};
            bins s3  = {16'h0008};
            bins s4  = {16'h0010};
            bins s5  = {16'h0020};
            bins s6  = {16'h0040};
            bins s7  = {16'h0080};
            bins s8  = {16'h0100};
            bins s9  = {16'h0200};
            bins s10 = {16'h0400};
            bins s11 = {16'h0800};
            bins s12 = {16'h1000};
            bins s13 = {16'h2000};
            bins s14 = {16'h4000};
            bins s15 = {16'h8000};
        }

        cp_pwm0: coverpoint cov_out_item.pwm_out[0] {
            bins low  = {1'b0};
            bins high = {1'b1};
        }

        cp_pwm1: coverpoint cov_out_item.pwm_out[1] {
            bins low  = {1'b0};
            bins high = {1'b1};
        }

        cp_pwm2: coverpoint cov_out_item.pwm_out[2] {
            bins low  = {1'b0};
            bins high = {1'b1};
        }

        cp_pwm3: coverpoint cov_out_item.pwm_out[3] {
            bins low  = {1'b0};
            bins high = {1'b1};
        }
    endgroup

    // Constructor
    function new(string name = "asic_coverage", uvm_component parent = null);
        super.new(name, parent);
        cfg_cg  = new();
        data_cg = new();
        out_cg  = new();

        cfg_export  = new("cfg_export", this);
        data_export = new("data_export", this);
        out_export  = new("out_export", this);

        current_mode   = 1'b0;
        current_freeze = 1'b0;
    endfunction

    // Sample configuration interface transactions
    virtual function void write_cov_cfg(asic_config_seq_item item);
        cov_cfg_item = item;
        if (item.mode_wr) current_mode = item.mode_in;
        cfg_cg.sample();
    endfunction

    // Sample datapath and freeze transactions
    virtual function void write_cov_data(asic_data_seq_item item);
        cov_data_item = item;
        current_freeze = item.freeze;
        data_cg.sample();
    endfunction

    // Sample output sensor and PWM transactions
    virtual function void write_cov_out(asic_output_seq_item item);
        cov_out_item = item;
        out_cg.sample();
    endfunction

    // Report final functional coverage metrics
    virtual function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        `uvm_info("COV_REPORT", $sformatf("\n=================== FUNCTIONAL COVERAGE REPORT ===================\nConfiguration Coverage: %0.2f %%\nDatapath/Freeze Coverage: %0.2f %%\nOutput/Actuator Coverage: %0.2f %%\nOverall Functional Coverage: %0.2f %%\n==================================================================",
            cfg_cg.get_coverage(), data_cg.get_coverage(), out_cg.get_coverage(),
            (cfg_cg.get_coverage() + data_cg.get_coverage() + out_cg.get_coverage()) / 3.0), UVM_LOW)
    endfunction

endclass

`endif // ASIC_COVERAGE_SV
