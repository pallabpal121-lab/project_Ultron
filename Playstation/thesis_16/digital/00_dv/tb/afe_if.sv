// ========================================================================
// Behavioral AFE/ADC Observation Interface (Simulation Wrapper Only)
// Keeps behavioral AFE model signals decoupled from digital asic_if.
// ========================================================================
`ifndef AFE_IF_SV
`define AFE_IF_SV

interface afe_if (input logic clk, input logic rst);

    logic        afe_data_valid;
    logic [31:0] afe_digital_data;

    clocking monitor_cb @(posedge clk);
        default input #1ns output #1ns;
        input afe_data_valid;
        input afe_digital_data;
    endclocking

    modport monitor (clocking monitor_cb, input rst);

endinterface

`endif // AFE_IF_SV
