create_clock -name clk -period 12 [get_ports clk]
set_input_delay 2 -clock clk [get_ports {rst cfg_wr lane_sel f_sel mode_wr mode_in data_valid digital_data freeze}]
set_output_delay 2 -clock clk [all_outputs]
