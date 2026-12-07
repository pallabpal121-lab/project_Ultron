// ========================================================================
// ASIC Functional Coverage Collector (UVM Subscriber)
// ========================================================================
`ifndef ASIC_COVERAGE_SV
`define ASIC_COVERAGE_SV

class asic_coverage extends uvm_component;

    `uvm_component_utils(asic_coverage)

    `uvm_analysis_imp_decl(_cov_cfg)
    `uvm_analysis_imp_decl(_cov_data)
    `uvm_analysis_imp_decl(_cov_out)

    uvm_analysis_imp_cov_cfg  #(asic_config_seq_item, asic_coverage) cfg_export;
    uvm_analysis_imp_cov_data #(asic_data_seq_item,   asic_coverage) data_export;
    uvm_analysis_imp_cov_out  #(asic_output_seq_item, asic_coverage) out_export;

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
            bins mode_write_en  = {1'b1};
            bins mode_write_dis = {1'b0};
        }

        cp_mode_in: coverpoint current_mode {
            bins mode_0_4x4 = {1'b0};
            bins mode_1_2x8 = {1'b1};
        }

        cross_lane_x_fdiv: cross cp_lane_sel, cp_f_sel iff (cov_cfg_item.cfg_wr);
        cross_lane_x_mode: cross cp_lane_sel, cp_mode_in iff (cov_cfg_item.cfg_wr);
    endgroup

    // --------------------------------------------------------------------
    // Functional Covergroup: Datapath, Duty Boundaries and Freeze Control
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

        cp_mode_data: coverpoint current_mode {
            bins mode_0_4x4 = {1'b0};
            bins mode_1_2x8 = {1'b1};
        }

        cp_duty_ch0: coverpoint cov_data_item.digital_data[7:0] iff (cov_data_item.data_valid && !cov_data_item.freeze) {
            bins zero     = {8'h00};
            bins low_rng  = {[8'h01:8'h7F]};
            bins high_rng = {[8'h80:8'hFE]};
            bins max_duty = {8'hFF};
        }

        cross_valid_x_freeze: cross cp_data_valid, cp_freeze;
        cross_valid_x_mode:   cross cp_data_valid, cp_mode_data iff (!cov_data_item.freeze);
    endgroup

    // --------------------------------------------------------------------
    // Functional Covergroup: Multi-Hot Sensor Matrix & PWM Actuators
    // --------------------------------------------------------------------
    covergroup out_cg;
        option.per_instance = 1;
        option.name = "cg_asic_outputs";

        // Per-bit sensor activation covers multi-hot Mode 0 (4x4) and Mode 1 (2x8)
        cp_s0:  coverpoint cov_out_item.sensor_sel[0]  { bins hit = {1'b1}; }
        cp_s1:  coverpoint cov_out_item.sensor_sel[1]  { bins hit = {1'b1}; }
        cp_s2:  coverpoint cov_out_item.sensor_sel[2]  { bins hit = {1'b1}; }
        cp_s3:  coverpoint cov_out_item.sensor_sel[3]  { bins hit = {1'b1}; }
        cp_s4:  coverpoint cov_out_item.sensor_sel[4]  { bins hit = {1'b1}; }
        cp_s5:  coverpoint cov_out_item.sensor_sel[5]  { bins hit = {1'b1}; }
        cp_s6:  coverpoint cov_out_item.sensor_sel[6]  { bins hit = {1'b1}; }
        cp_s7:  coverpoint cov_out_item.sensor_sel[7]  { bins hit = {1'b1}; }
        cp_s8:  coverpoint cov_out_item.sensor_sel[8]  { bins hit = {1'b1}; }
        cp_s9:  coverpoint cov_out_item.sensor_sel[9]  { bins hit = {1'b1}; }
        cp_s10: coverpoint cov_out_item.sensor_sel[10] { bins hit = {1'b1}; }
        cp_s11: coverpoint cov_out_item.sensor_sel[11] { bins hit = {1'b1}; }
        cp_s12: coverpoint cov_out_item.sensor_sel[12] { bins hit = {1'b1}; }
        cp_s13: coverpoint cov_out_item.sensor_sel[13] { bins hit = {1'b1}; }
        cp_s14: coverpoint cov_out_item.sensor_sel[14] { bins hit = {1'b1}; }
        cp_s15: coverpoint cov_out_item.sensor_sel[15] { bins hit = {1'b1}; }

        cp_pwm0: coverpoint cov_out_item.pwm_out[0] { bins low = {1'b0}; bins high = {1'b1}; }
        cp_pwm1: coverpoint cov_out_item.pwm_out[1] { bins low = {1'b0}; bins high = {1'b1}; }
        cp_pwm2: coverpoint cov_out_item.pwm_out[2] { bins low = {1'b0}; bins high = {1'b1}; }
        cp_pwm3: coverpoint cov_out_item.pwm_out[3] { bins low = {1'b0}; bins high = {1'b1}; }

        cp_out_mode: coverpoint current_mode {
            bins mode_0_4x4 = {1'b0};
            bins mode_1_2x8 = {1'b1};
        }
    endgroup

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

    virtual function void write_cov_cfg(asic_config_seq_item item);
        cov_cfg_item = item;
        if (item.mode_wr) current_mode = item.mode_in;
        cfg_cg.sample();
    endfunction

    virtual function void write_cov_data(asic_data_seq_item item);
        cov_data_item = item;
        current_freeze = item.freeze;
        data_cg.sample();
    endfunction

    virtual function void write_cov_out(asic_output_seq_item item);
        cov_out_item = item;
        out_cg.sample();
    endfunction

    virtual function void report_phase(uvm_phase phase);
        super.report_phase(phase);
        `uvm_info("COV_REPORT", $sformatf("\n=================== FUNCTIONAL COVERAGE REPORT ===================\nConfiguration Coverage: %0.2f %%\nDatapath/Freeze Coverage: %0.2f %%\nOutput/Actuator Coverage: %0.2f %%\nOverall Functional Coverage: %0.2f %%\n==================================================================",
            cfg_cg.get_coverage(), data_cg.get_coverage(), out_cg.get_coverage(),
            (cfg_cg.get_coverage() + data_cg.get_coverage() + out_cg.get_coverage()) / 3.0), UVM_LOW)
    endfunction

endclass

`endif // ASIC_COVERAGE_SV
