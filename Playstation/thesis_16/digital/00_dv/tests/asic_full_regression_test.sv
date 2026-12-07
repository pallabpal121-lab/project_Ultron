// ========================================================================
// ASIC Full Regression UVM Test
// ========================================================================
`ifndef ASIC_FULL_REGRESSION_TEST_SV
`define ASIC_FULL_REGRESSION_TEST_SV

class asic_full_regression_test extends asic_base_test;

    `uvm_component_utils(asic_full_regression_test)

    function new(string name = "asic_full_regression_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    virtual task run_phase(uvm_phase phase);
        asic_full_regression_virtual_seq vseq;

        phase.raise_objection(this);
        `uvm_info("FULL_REG_TEST", "Executing UVM Full Regression Test...", UVM_LOW)

        vseq = asic_full_regression_virtual_seq::type_id::create("vseq");
        vseq.start(env.virtual_sequencer);

        #5us;

        `uvm_info("FULL_REG_TEST", "UVM Full Regression Test complete. Dropping objection.", UVM_LOW)
        phase.drop_objection(this);
    endtask

endclass

`endif // ASIC_FULL_REGRESSION_TEST_SV
