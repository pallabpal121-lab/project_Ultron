`timescale 1ns/1ps

module tb;

    logic clk;
    logic rst;
    logic [31:0] count;

    // DUT Instantiation
    counter dut (
        .i_clk(clk),
        .i_reset(rst),
        .o_out(count)
    );

    // Clock Generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Reset Generation
    initial begin
        rst = 1;
        #20;
        rst = 0;
    end

    // Waveform Dump
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
    end

endmodule
