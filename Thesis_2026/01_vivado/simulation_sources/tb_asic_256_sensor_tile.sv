`timescale 1ns/1ps

module tb_asic_256_sensor_tile;

    reg         rst;
    reg         mode;
    reg         freeze;
    reg [15:0]  block_enable;
    reg [63:0]  f_clk_256;
    wire [255:0] sensor_sel_256;

    integer errors;
    integer checks;
    integer seen4 [0:15][0:3];
    integer seen8 [0:15][0:1];

    asic_256_sensor_tile dut (
        .rst            (rst),
        .mode           (mode),
        .freeze         (freeze),
        .block_enable   (block_enable),
        .f_clk_256      (f_clk_256),
        .sensor_sel_256 (sensor_sel_256)
    );

    genvar b;
    generate
        for (b = 0; b < 16; b = b + 1) begin : CLKGEN
            initial begin f_clk_256[b*4 + 0] = 1'b0; forever #5  f_clk_256[b*4 + 0] = ~f_clk_256[b*4 + 0]; end
            initial begin f_clk_256[b*4 + 1] = 1'b0; forever #10 f_clk_256[b*4 + 1] = ~f_clk_256[b*4 + 1]; end
            initial begin f_clk_256[b*4 + 2] = 1'b0; forever #20 f_clk_256[b*4 + 2] = ~f_clk_256[b*4 + 2]; end
            initial begin f_clk_256[b*4 + 3] = 1'b0; forever #40 f_clk_256[b*4 + 3] = ~f_clk_256[b*4 + 3]; end
        end
    endgenerate

    function integer count_ones_256;
        input [255:0] value;
        integer i;
        begin
            count_ones_256 = 0;
            for (i = 0; i < 256; i = i + 1)
                count_ones_256 = count_ones_256 + value[i];
        end
    endfunction

    function integer is_onehot4;
        input [3:0] value;
        begin
            is_onehot4 = (value != 4'b0000) && ((value & (value - 1'b1)) == 4'b0000);
        end
    endfunction

    function integer is_onehot8;
        input [7:0] value;
        begin
            is_onehot8 = (value != 8'b00000000) && ((value & (value - 1'b1)) == 8'b00000000);
        end
    endfunction

    task automatic check;
        input string name;
        input bit condition;
        begin
            checks = checks + 1;
            if (!condition) begin
                errors = errors + 1;
                $display("  [FAIL] %0s at %0t", name, $time);
            end else begin
                $display("  [PASS] %0s", name);
            end
        end
    endtask

    task check_mode0_structure;
        integer bi;
        integer gi;
        reg [3:0] group4;
        begin
            check("mode0 total active sensors = 64", count_ones_256(sensor_sel_256) == 64);
            for (bi = 0; bi < 16; bi = bi + 1) begin
                for (gi = 0; gi < 4; gi = gi + 1) begin
                    group4 = sensor_sel_256[bi*16 + gi*4 +: 4];
                    check("mode0 each 4-sensor group one-hot", is_onehot4(group4));
                end
            end
        end
    endtask

    task check_mode1_structure;
        integer bi;
        integer gi;
        reg [7:0] group8;
        begin
            check("mode1 total active sensors = 32", count_ones_256(sensor_sel_256) == 32);
            for (bi = 0; bi < 16; bi = bi + 1) begin
                for (gi = 0; gi < 2; gi = gi + 1) begin
                    group8 = sensor_sel_256[bi*16 + gi*8 +: 8];
                    check("mode1 each 8-sensor group one-hot", is_onehot8(group8));
                end
            end
        end
    endtask

    task collect_mode0_coverage;
        integer sample;
        integer bi;
        integer gi;
        begin
            for (bi = 0; bi < 16; bi = bi + 1)
                for (gi = 0; gi < 4; gi = gi + 1)
                    seen4[bi][gi] = 0;

            for (sample = 0; sample < 512; sample = sample + 1) begin
                #10;
                for (bi = 0; bi < 16; bi = bi + 1) begin
                    for (gi = 0; gi < 4; gi = gi + 1) begin
                        seen4[bi][gi] = seen4[bi][gi] |
                            sensor_sel_256[bi*16 + gi*4 +: 4];
                    end
                end
            end

            for (bi = 0; bi < 16; bi = bi + 1)
                for (gi = 0; gi < 4; gi = gi + 1)
                    check("mode0 group observed all 4 states", seen4[bi][gi] == 4'hF);
        end
    endtask

    task collect_mode1_coverage;
        integer sample;
        integer bi;
        integer gi;
        begin
            for (bi = 0; bi < 16; bi = bi + 1)
                for (gi = 0; gi < 2; gi = gi + 1)
                    seen8[bi][gi] = 0;

            for (sample = 0; sample < 1024; sample = sample + 1) begin
                #10;
                for (bi = 0; bi < 16; bi = bi + 1) begin
                    for (gi = 0; gi < 2; gi = gi + 1) begin
                        seen8[bi][gi] = seen8[bi][gi] |
                            sensor_sel_256[bi*16 + gi*8 +: 8];
                    end
                end
            end

            for (bi = 0; bi < 16; bi = bi + 1)
                for (gi = 0; gi < 2; gi = gi + 1)
                    check("mode1 group observed all 8 states", seen8[bi][gi] == 8'hFF);
        end
    endtask

    initial begin
        $display("========================================");
        $display("  256-SENSOR SKIN-CELL TILE TEST START");
        $display("========================================");

        errors = 0;
        checks = 0;
        rst = 1'b1;
        mode = 1'b0;
        freeze = 1'b0;
        block_enable = 16'hFFFF;

        #100;
        check("256-sensor selection zero during reset", sensor_sel_256 == 256'd0);
        rst = 1'b0;

        #200;
        check_mode0_structure();
        collect_mode0_coverage();

        freeze = 1'b1;
        #100;
        begin : freeze_block
            reg [255:0] frozen_value;
            frozen_value = sensor_sel_256;
            #500;
            check("freeze holds 256-sensor selection stable", sensor_sel_256 == frozen_value);
        end

        freeze = 1'b0;
        #100;
        block_enable = 16'hEFFF;
        #200;
        check("disabled 16-sensor subcell masked to zero", sensor_sel_256[12*16 +: 16] == 16'h0000);
        block_enable = 16'hFFFF;

        mode = 1'b1;
        #400;
        check_mode1_structure();
        collect_mode1_coverage();

        $display("\n========================================");
        if (errors == 0)
            $display("  RESULT: PASS (%0d/%0d checks passed)", checks, checks);
        else
            $display("  RESULT: FAIL (%0d/%0d checks failed)", errors, checks);
        $display("  Final active sensor count = %0d", count_ones_256(sensor_sel_256));
        $display("========================================\n");
        $finish;
    end

    initial begin
        #50000;
        $display("  RESULT: FAIL (timeout)");
        $finish;
    end

endmodule
