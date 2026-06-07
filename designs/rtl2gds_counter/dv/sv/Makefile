all:
	iverilog -g2012 -o simv ../../counter.v tb_counter.sv
	vvp simv

wave:
	gtkwave dump.vcd

clean:
	rm -rf simv dump.vcd
