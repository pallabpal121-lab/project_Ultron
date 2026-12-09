// =========================================================================
// UVM integration test for the behavioral AFE/ADC model and ASIC RTL.
// =========================================================================
`ifndef ASIC_BEHAVIORAL_AFE_TEST_SV
`define ASIC_BEHAVIORAL_AFE_TEST_SV

class asic_behavioral_afe_test extends asic_base_test;

    virtual asic_if vif;
    virtual afe_if  afe_vif;

    `uvm_component_utils(asic_behavioral_afe_test)

    function new(string name = "asic_behavioral_afe_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if (!uvm_config_db#(virtual asic_if)::get(this, "", "vif", vif))
            `uvm_fatal("AFE_TEST_NO_VIF", "The behavioral AFE UVM test requires the ASIC interface")
        if (!uvm_config_db#(virtual afe_if)::get(this, "", "afe_vif", afe_vif))
            `uvm_fatal("AFE_TEST_NO_AFEVIF", "The behavioral AFE UVM test requires the behavioral AFE interface")
    endfunction

    task automatic configure_lane(input bit [1:0] lane, input bit [1:0] frequency);
        asic_config_write_seq config_seq;
        config_seq = asic_config_write_seq::type_id::create($sformatf("lane%0d_config", lane));
        config_seq.target_lane = lane;
        config_seq.target_f_sel = frequency;
        config_seq.start(env.virtual_sequencer.config_seqr);
    endtask

    task automatic set_mode(input bit mode);
        asic_mode_write_seq mode_seq;
        mode_seq = asic_mode_write_seq::type_id::create($sformatf("mode%0d_config", mode));
        mode_seq.target_mode = mode;
        mode_seq.start(env.virtual_sequencer.config_seqr);
    endtask

    task automatic check_mode_samples(input bit mode, input integer expected_samples);
        integer observed_samples;
        integer elapsed_cycles;
        integer u1_active_samples;
        integer u1_isolated_samples;
        integer u2_active_samples;
        integer pwm_active_samples;
        logic [31:0] adc_data;
        logic [3:0] pwm;
        asic_data_write_seq data_seq;
        begin
            observed_samples = 0;
            elapsed_cycles = 0;
            u1_active_samples = 0;
            u1_isolated_samples = 0;
            u2_active_samples = 0;
            pwm_active_samples = 0;

            while ((observed_samples < expected_samples) &&
                   (elapsed_cycles < expected_samples * 30)) begin
                @(afe_vif.monitor_cb);
                elapsed_cycles++;
                if (afe_vif.monitor_cb.afe_data_valid) begin
                    adc_data = afe_vif.monitor_cb.afe_digital_data;
                    if ($isunknown(adc_data))
                        `uvm_fatal("AFE_UNKNOWN", "Behavioral AFE/ASIC produced unknown data")

                    observed_samples++;
                    if ((adc_data[7:0] != 8'd0) || (adc_data[23:16] != 8'd0))
                        u2_active_samples++;

                    if (mode == 1'b0) begin
                        if ((adc_data[15:8] != 8'd0) && (adc_data[31:24] != 8'd0))
                            u1_active_samples++;
                    end else if ((adc_data[15:8] == 8'd0) && (adc_data[31:24] == 8'd0)) begin
                        u1_isolated_samples++;
                    end else begin
                        `uvm_fatal("AFE_U1_ISOLATION", "Mode 1 U1 ADC channels must be clamped to zero")
                    end

                    data_seq = asic_data_write_seq::type_id::create(
                        $sformatf("afe_data_sample_%0d", observed_samples)
                    );
                    data_seq.wdata = adc_data;
                    data_seq.start(env.virtual_sequencer.data_seqr);
                    @(vif.monitor_cb);
                    pwm = vif.monitor_cb.pwm_out;
                    if ($isunknown(pwm))
                        `uvm_fatal("AFE_UNKNOWN_PWM", "ASIC PWM output contains unknown values")
                    if (pwm != 4'b0000)
                        pwm_active_samples++;
                end
            end

            if (observed_samples != expected_samples)
                `uvm_fatal("AFE_SAMPLE_TIMEOUT", $sformatf(
                    "Mode %0d received only %0d/%0d AFE samples",
                    mode, observed_samples, expected_samples))
            if (u2_active_samples != expected_samples)
                `uvm_fatal("AFE_U2_INACTIVE", $sformatf("Mode %0d U2 active on %0d/%0d samples",
                           mode, u2_active_samples, expected_samples))
            if ((mode == 1'b0) && (pwm_active_samples == 0))
                `uvm_fatal("AFE_PWM_INACTIVE", $sformatf("Mode %0d produced no PWM activity", mode))

            if (mode == 1'b0) begin
                if (u1_active_samples != expected_samples)
                    `uvm_fatal("AFE_U1_INACTIVE", $sformatf("Mode 0 U1 active on %0d/%0d samples",
                               u1_active_samples, expected_samples))
                `uvm_info("AFE_MODE0_PASS", $sformatf(
                    "Mode 0: U1/U2 active on %0d samples; PWM active on %0d samples",
                    u1_active_samples, pwm_active_samples), UVM_LOW)
            end else begin
                if (u1_isolated_samples != expected_samples)
                    `uvm_fatal("AFE_U1_ISOLATION", $sformatf("Mode 1 U1 isolated on %0d/%0d samples",
                               u1_isolated_samples, expected_samples))
                `uvm_info("AFE_MODE1_PASS", $sformatf(
                    "Mode 1: U1 isolated and U2 active on %0d samples",
                    u1_isolated_samples), UVM_LOW)
            end
        end
    endtask

    virtual task run_phase(uvm_phase phase);
        phase.raise_objection(this);

        repeat (12) @(vif.monitor_cb);
        for (int lane = 0; lane < 4; lane++)
            configure_lane(lane[1:0], 2'd0);

        set_mode(1'b0);
        #200us;
        check_mode_samples(1'b0, 100);

        set_mode(1'b1);
        #200us;
        check_mode_samples(1'b1, 100);

        `uvm_info("AFE_UVM_PASS", "Behavioral AFE/ADC plus ASIC UVM integration test passed.", UVM_LOW)
        phase.drop_objection(this);
    endtask
endclass

`endif
