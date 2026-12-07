# ==============================================================================
# Synopsys Design Constraints (SDC) - Single 20 MHz Crystal Clock
# ==============================================================================
create_clock -name clk -period 50.0 [get_ports clk]

# Clock uncertainty (PLL/XTAL jitter + margin) and slew signoff limits
set_clock_uncertainty -setup 0.50 [get_clocks clk]
set_clock_uncertainty -hold  0.15 [get_clocks clk]
set_clock_transition  0.25        [get_clocks clk]
set_max_transition    1.20        [current_design]

# Realistic I/O boundary slew & capacitive load
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {rst cfg_wr lane_sel[*] f_sel[*] mode_wr mode_in data_valid digital_data[*] freeze}]
set_load 0.05 [get_ports {sensor_sel[*] pwm_out[*]}]

set_input_delay  2.0 -clock clk [get_ports {rst cfg_wr lane_sel[*] f_sel[*] mode_wr mode_in data_valid digital_data[*] freeze}]
set_output_delay 2.0 -clock clk [get_ports {sensor_sel[*] pwm_out[*]}]
