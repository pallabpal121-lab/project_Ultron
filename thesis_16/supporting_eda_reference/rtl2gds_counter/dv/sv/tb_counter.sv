`timescale 1ns/1ps

module tb;

    logic clk;
    logic rst;
    logic [31:0] count;

    // DUT
    counter dut (
        .i_clk(clk),
        .i_reset(rst),
        .o_out(count)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test sequence
    initial begin

        // Waveform dump
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);

        // Reset
        rst = 1;
        #20;

        rst = 0;

        // Run simulation
        #200;

        $display("Final Count = %0d", count);

        $finish;
    end

endmodule
