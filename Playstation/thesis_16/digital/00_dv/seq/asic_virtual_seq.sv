// ========================================================================
// ASIC Virtual Sequences
// ========================================================================
`ifndef ASIC_VIRTUAL_SEQ_SV
`define ASIC_VIRTUAL_SEQ_SV

// Base Virtual Sequence
class asic_base_virtual_seq extends uvm_sequence;

    `uvm_object_utils(asic_base_virtual_seq)
    `uvm_declare_p_sequencer(asic_virtual_sequencer)

    function new(string name = "asic_base_virtual_seq");
        super.new(name);
    endfunction

endclass


// Default test virtual sequence coordinating config and data agents
class asic_default_virtual_seq extends asic_base_virtual_seq;

    `uvm_object_utils(asic_default_virtual_seq)

    function new(string name = "asic_default_virtual_seq");
        super.new(name);
    endfunction

    virtual task body();
        // Child sequence instances
        asic_config_write_seq config_seqs[4];
        asic_mode_write_seq   mode_seq;
        asic_data_write_seq   data_seq;
        asic_data_freeze_seq  freeze_seq;

        `uvm_info("VIRT_SEQ", "Starting virtual sequence execution...", UVM_LOW)

        // 1. Wait for design out of reset
        #500ns;

        // 2. Configure frequency dividers for all 4 lanes
        for (int i = 0; i < 4; i++) begin
            config_seqs[i] = asic_config_write_seq::type_id::create($sformatf("config_seq_%0d", i));
            config_seqs[i].target_lane = i[1:0];
            config_seqs[i].target_f_sel = (i + 1) % 4; // Lane 0 gets tap 1, Lane 1 gets tap 2, etc.
            config_seqs[i].start(p_sequencer.config_seqr);
        end

        // 3. Set operating mode to Mode 1 (2x8 configuration)
        mode_seq = asic_mode_write_seq::type_id::create("mode_seq");
        mode_seq.target_mode = 1'b1;
        mode_seq.start(p_sequencer.config_seqr);

        // 4. Update actuator compare duty cycles
        // Mode 1: 2x8 requires two banked writes to update all 4 channels
        // Write Bank 0 (updates channel 0 and 1)
        data_seq = asic_data_write_seq::type_id::create("data_seq_bank0");
        data_seq.wdata = 32'h00FF_0055; // Channel 0 duty = 0x55, Channel 1 duty = 0xFF
        data_seq.start(p_sequencer.data_seqr);

        // Write Bank 1 (updates channel 2 and 3)
        data_seq = asic_data_write_seq::type_id::create("data_seq_bank1");
        data_seq.wdata = 32'hAA00_8800; // Channel 2 duty = 0x88, Channel 3 duty = 0xAA
        data_seq.start(p_sequencer.data_seqr);

        // Let simulation run across multiple prescaled sensor ticks (20 kHz) and PWM periods (78.125 kHz)
        #150us;

        // 5. Apply operational freeze
        freeze_seq = asic_data_freeze_seq::type_id::create("freeze_seq_active");
        freeze_seq.target_freeze = 1'b1;
        freeze_seq.start(p_sequencer.data_seqr);

        #20us;

        // 6. Release freeze and continue simulation
        freeze_seq = asic_data_freeze_seq::type_id::create("freeze_seq_inactive");
        freeze_seq.target_freeze = 1'b0;
        freeze_seq.start(p_sequencer.data_seqr);

        #150us;

        `uvm_info("VIRT_SEQ", "Virtual sequence execution complete.", UVM_LOW)
    endtask

endclass


// Full regression virtual sequence targeting 100% functional & Mode 0/1 coverage
class asic_full_regression_virtual_seq extends asic_base_virtual_seq;

    `uvm_object_utils(asic_full_regression_virtual_seq)

    function new(string name = "asic_full_regression_virtual_seq");
        super.new(name);
    endfunction

    virtual task body();
        asic_config_write_seq cfg_seq;
        asic_mode_write_seq   mode_seq;
        asic_data_write_seq   data_seq;
        asic_data_freeze_seq  freeze_seq;
        asic_data_seq_item    freeze_valid_item;

        `uvm_info("REG_VSEQ", "Starting full regression virtual sequence...", UVM_LOW)
        #500ns;

        // 1. Mode 0 (4x4): exercise all 16 (lane_sel x f_sel) crosses while in Mode 0
        mode_seq = asic_mode_write_seq::type_id::create("m0_mode");
        mode_seq.target_mode = 1'b0;
        mode_seq.start(p_sequencer.config_seqr);

        for (int f = 3; f >= 0; f--) begin
            for (int lane = 0; lane < 4; lane++) begin
                cfg_seq = asic_config_write_seq::type_id::create($sformatf("m0_cfg_l%0d_f%0d", lane, f));
                cfg_seq.target_lane  = lane[1:0];
                cfg_seq.target_f_sel = f[1:0];
                cfg_seq.start(p_sequencer.config_seqr);
            end
        end
        // Ends with all 4 lanes at f_sel=0 (10 kHz -> 100 us/step), sweep all 4 sensors
        // Plus drive duty cycles covering zero, low, high, max (0xFF, 0x80, 0x40, 0x10)
        data_seq = asic_data_write_seq::type_id::create("m0_duty_nonzero");
        data_seq.wdata = 32'hFF80_4010; // Ch0=16, Ch1=64, Ch2=128, Ch3=255
        data_seq.start(p_sequencer.data_seqr);
        #450us; // >4 full sensor steps at 10 kHz and >35 PWM frames (78.125 kHz)

        // Drive Ch0=0xFF (max_duty) and Ch0=0xA0 (high_rng), then Ch0=0x00 (zero)
        data_seq = asic_data_write_seq::type_id::create("m0_duty_max");
        data_seq.wdata = 32'h4080_C0FF;
        data_seq.start(p_sequencer.data_seqr);
        #40us;

        data_seq = asic_data_write_seq::type_id::create("m0_duty_high");
        data_seq.wdata = 32'h6040_20A0;
        data_seq.start(p_sequencer.data_seqr);
        #40us;

        // Drive Ch0=0x00 and Ch3=0xFE to verify duty=0 enforcement and boundary=0xFE
        data_seq = asic_data_write_seq::type_id::create("m0_duty_zero_max");
        data_seq.wdata = 32'hFE40_2000;
        data_seq.start(p_sequencer.data_seqr);
        #50us;

        // Exercise freeze=1 with simultaneous data_valid=1 (ignored update) and normal freeze
        freeze_seq = asic_data_freeze_seq::type_id::create("m0_freeze_on");
        freeze_seq.target_freeze = 1'b1;
        freeze_seq.start(p_sequencer.data_seqr);

        `uvm_do_on_with(freeze_valid_item, p_sequencer.data_seqr, {
            data_valid   == 1'b1;
            digital_data == 32'h1234_5678;
            freeze       == 1'b1;
        })
        #20us;

        freeze_seq = asic_data_freeze_seq::type_id::create("m0_freeze_off");
        freeze_seq.target_freeze = 1'b0;
        freeze_seq.start(p_sequencer.data_seqr);
        #40us;

        // 2. Mode 1 (2x8): exercise all lane_sel x Mode 1 crosses and 8-sensor sweep per lane
        mode_seq = asic_mode_write_seq::type_id::create("m1_mode");
        mode_seq.target_mode = 1'b1;
        mode_seq.start(p_sequencer.config_seqr);

        for (int f = 3; f >= 0; f--) begin
            for (int lane = 0; lane < 4; lane++) begin
                cfg_seq = asic_config_write_seq::type_id::create($sformatf("m1_cfg_l%0d_f%0d", lane, f));
                cfg_seq.target_lane  = lane[1:0];
                cfg_seq.target_f_sel = f[1:0];
                cfg_seq.start(p_sequencer.config_seqr);
            end
        end

        // Bank 0 active window -> bank flips to 1 (PWM ch 2 & 3 active)
        data_seq = asic_data_write_seq::type_id::create("m1_bank0");
        data_seq.wdata = 32'h00FF_0055;
        data_seq.start(p_sequencer.data_seqr);

        // Hold Mode 1 long enough to sweep all 8 sensors at 10 kHz (~850 us)
        // First set bank 1 write after 60 us so Bank 0 (ch 0 & 1) also runs steady PWM frames
        data_seq = asic_data_write_seq::type_id::create("m1_duty_bank1");
        data_seq.wdata = 32'hAA20_8840;
        // Wait first with Ch2/Ch3 active then update Ch2/Ch3 & switch back to Bank 0
        #60us;
        data_seq.start(p_sequencer.data_seqr); // Now bank==0 -> Ch0=0x55, Ch1=0xFF active!
        #60us;
        // Write once more with Ch2=0x88, Ch3=0xAA -> bank==1 -> verify Ch2 & Ch3 exact pulses!
        data_seq = asic_data_write_seq::type_id::create("m1_duty_bank0_toggle");
        data_seq.wdata = 32'h00FF_0060;
        data_seq.start(p_sequencer.data_seqr);
        #750us;

        `uvm_info("REG_VSEQ", "Full regression virtual sequence complete.", UVM_LOW)
    endtask

endclass

`endif // ASIC_VIRTUAL_SEQ_SV
