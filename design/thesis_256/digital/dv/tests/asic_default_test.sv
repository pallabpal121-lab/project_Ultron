// ========================================================================
// ASIC Default UVM Test
// ========================================================================
`ifndef ASIC_DEFAULT_TEST_SV
`define ASIC_DEFAULT_TEST_SV

class asic_default_test extends asic_base_test;

    `uvm_component_utils(asic_default_test)

    // Constructor
    function new(string name = "asic_default_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    // Run Phase
    virtual task run_phase(uvm_phase phase);
        asic_default_virtual_seq vseq;

        // Raise objection to keep simulation alive
        phase.raise_objection(this);
        `uvm_info("DEFAULT_TEST", "Executing UVM Default Test...", UVM_LOW)

        // Create and start virtual sequence
        vseq = asic_default_virtual_seq::type_id::create("vseq");
        vseq.start(env.virtual_sequencer);

        // Additional drain time for tail-end activity checks
        #5us;

        `uvm_info("DEFAULT_TEST", "UVM Default Test complete. Dropping objection.", UVM_LOW)
        phase.drop_objection(this);
    endtask

endclass

`endif // ASIC_DEFAULT_TEST_SV
