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
        #100ns;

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

        // Let simulation run to check PWM output pulse widths
        #10us;

        // 5. Apply operational freeze
        freeze_seq = asic_data_freeze_seq::type_id::create("freeze_seq_active");
        freeze_seq.target_freeze = 1'b1;
        freeze_seq.start(p_sequencer.data_seqr);

        #2us;

        // 6. Release freeze and continue simulation
        freeze_seq = asic_data_freeze_seq::type_id::create("freeze_seq_inactive");
        freeze_seq.target_freeze = 1'b0;
        freeze_seq.start(p_sequencer.data_seqr);

        #5us;

        `uvm_info("VIRT_SEQ", "Virtual sequence execution complete.", UVM_LOW)
    endtask

endclass

`endif // ASIC_VIRTUAL_SEQ_SV
