###############################################################################
#
# Created by PrimeTime write_sdc on Thu Nov 19 15:50:51 2026
#
###############################################################################

set sdc_version 2.2

set_units -time ns -capacitance pF -current uA -voltage V -resistance kOhm
###############################################################################
#  
# Units
# capacitive_load_unit           : 1 pF
# current_unit                   : 1e-06 A
# resistance_unit                : 1 kOhm
# time_unit                      : 1 ns
# voltage_unit                   : 1 V
###############################################################################
set_operating_conditions -analysis_type on_chip_variation  -library [get_libs \
 {tsl18fs120_scl_ss.db:tsl18fs120_scl_ss}] 
###############################################################################
# Clock Related Information
###############################################################################
create_clock -name clk -period 50000 -waveform { 0 25000 } [get_ports {clk}]
create_clock -name clk_pwm -period 100 -waveform { 0 50 } [get_ports {clk_pwm}]
set_clock_groups -asynchronous -name clk_async -group [get_clocks {clk}] \
 -group [get_clocks {clk_pwm}]
###############################################################################
# Point to Point exceptions
###############################################################################
set_multicycle_path  2 -setup -through [get_pins {u_sensor/mode}] 
set_multicycle_path  1 -hold -through [get_pins {u_sensor/mode}] 
###############################################################################
# External Delay Information
###############################################################################
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {rst}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {cfg_wr}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {lane_sel[1]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {lane_sel[0]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {f_sel[1]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {f_sel[0]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {mode_wr}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {mode_in}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {data_valid}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[31]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[30]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[29]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[28]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[27]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[26]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[25]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[24]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[23]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[22]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[21]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[20]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[19]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[18]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[17]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[16]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[15]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[14]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[13]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[12]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[11]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[10]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[9]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[8]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[7]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[6]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[5]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[4]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[3]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[2]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[1]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {digital_data[0]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {freeze}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {sensor_sel[15]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {sensor_sel[14]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {sensor_sel[13]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {sensor_sel[12]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {sensor_sel[11]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {sensor_sel[10]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {sensor_sel[9]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {sensor_sel[8]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {sensor_sel[7]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {sensor_sel[6]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {sensor_sel[5]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {sensor_sel[4]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {sensor_sel[3]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {sensor_sel[2]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {sensor_sel[1]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {sensor_sel[0]}]
set_output_delay  2 -clock [get_clocks {clk_pwm}] [get_ports {pwm_out[3]}]
set_output_delay  2 -clock [get_clocks {clk_pwm}] [get_ports {pwm_out[2]}]
set_output_delay  2 -clock [get_clocks {clk_pwm}] [get_ports {pwm_out[1]}]
set_output_delay  2 -clock [get_clocks {clk_pwm}] [get_ports {pwm_out[0]}]
###############################################################################
# POCV Information
###############################################################################
