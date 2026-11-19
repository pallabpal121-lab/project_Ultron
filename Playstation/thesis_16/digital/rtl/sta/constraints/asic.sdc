create_clock -name clk -period 50000 [get_ports clk]
create_clock -name clk_pwm -period 100 [get_ports clk_pwm]

set_clock_groups -asynchronous -name clk_async -group [get_clocks {clk}] -group [get_clocks {clk_pwm}]

set_input_delay 2 -clock clk [get_ports {rst cfg_wr lane_sel[*] f_sel[*] mode_wr mode_in data_valid digital_data[*] freeze}]
set_output_delay 2 -clock clk [get_ports {sensor_sel[*]}]
set_output_delay 2 -clock clk_pwm [get_ports {pwm_out[*]}]

set_multicycle_path -setup 2 -through [get_pins u_sensor/mode]
set_multicycle_path -hold 1 -through [get_pins u_sensor/mode]
