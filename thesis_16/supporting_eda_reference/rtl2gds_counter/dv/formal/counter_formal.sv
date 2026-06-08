module counter_formal;
    localparam WIDTH = 8;

    reg i_clk = 0;
    reg i_reset;
    wire [WIDTH-1:0] o_out;

    counter #(
        .WIDTH(WIDTH)
    ) dut (
        .o_out(o_out),
        .i_clk(i_clk),
        .i_reset(i_reset)
    );

    // Generate a formal clock from the solver's global clock.
    always @($global_clock) begin
        i_clk <= !i_clk;
    end

    reg f_past_valid = 0;
    always @(posedge i_clk) begin
        f_past_valid <= 1;
    end

    // Start from reset so the initial state is well-defined.
    always @(*) begin
        if (!f_past_valid) begin
            assume(i_reset);
        end
    end

    always @(posedge i_clk) begin
        if (i_reset) begin
            assert(o_out == 0);
        end

        if (f_past_valid) begin
            if ($past(i_reset)) begin
                assert(o_out == 0);
            end

            if (!$past(i_reset) && !i_reset) begin
                assert(o_out == $past(o_out) + 1'b1);
            end
        end
    end
endmodule
