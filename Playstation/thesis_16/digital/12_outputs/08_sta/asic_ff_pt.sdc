###############################################################################
#
# Created by PrimeTime write_sdc on Mon Dec  7 14:38:59 2026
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
 {tsl18fs120_scl_ff.db:tsl18fs120_scl_ff}]  -min tsl18fs120_scl_ff  -max \
 tsl18fs120_scl_ff 
###############################################################################
# Clock Related Information
###############################################################################
create_clock -name clk -period 50 -waveform { 0 25 } [get_ports {clk}]
set_propagated_clock [get_clocks {clk}]
set_clock_uncertainty -setup  0.5 [get_clocks {clk}]
set_clock_uncertainty -hold  0.15 [get_clocks {clk}]
set_clock_transition  0.25 [get_clocks {clk}]
set_timing_derate -cell_delay -net_delay -early 0.9 
set_timing_derate -cell_delay -net_delay -late 1.1 
###############################################################################
# Clock Latency Infomation
###############################################################################
set_propagated_clock [get_ports {clk}]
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
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {pwm_out[3]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {pwm_out[2]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {pwm_out[1]}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {pwm_out[0]}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {test_se}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {test_si}]
set_output_delay  2 -clock [get_clocks {clk}] [get_ports {test_so}]
set_input_delay  2 -clock [get_clocks {clk}] [get_ports {test_mode}]
set_load -pin_load  0.05 [get_ports {sensor_sel[15]}]
set_load -pin_load  0.05 [get_ports {sensor_sel[14]}]
set_load -pin_load  0.05 [get_ports {sensor_sel[13]}]
set_load -pin_load  0.05 [get_ports {sensor_sel[12]}]
set_load -pin_load  0.05 [get_ports {sensor_sel[11]}]
set_load -pin_load  0.05 [get_ports {sensor_sel[10]}]
set_load -pin_load  0.05 [get_ports {sensor_sel[9]}]
set_load -pin_load  0.05 [get_ports {sensor_sel[8]}]
set_load -pin_load  0.05 [get_ports {sensor_sel[7]}]
set_load -pin_load  0.05 [get_ports {sensor_sel[6]}]
set_load -pin_load  0.05 [get_ports {sensor_sel[5]}]
set_load -pin_load  0.05 [get_ports {sensor_sel[4]}]
set_load -pin_load  0.05 [get_ports {sensor_sel[3]}]
set_load -pin_load  0.05 [get_ports {sensor_sel[2]}]
set_load -pin_load  0.05 [get_ports {sensor_sel[1]}]
set_load -pin_load  0.05 [get_ports {sensor_sel[0]}]
set_load -pin_load  0.05 [get_ports {pwm_out[3]}]
set_load -pin_load  0.05 [get_ports {pwm_out[2]}]
set_load -pin_load  0.05 [get_ports {pwm_out[1]}]
set_load -pin_load  0.05 [get_ports {pwm_out[0]}]
set_load -pin_load  0.05 [get_ports {test_so}]
set_max_transition  1.2 [current_design]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports {rst}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports {rst}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports {rst}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports {rst}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports {cfg_wr}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports {cfg_wr}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports {cfg_wr}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports {cfg_wr}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports {lane_sel[1]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports {lane_sel[1]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports {lane_sel[1]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports {lane_sel[1]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports {lane_sel[0]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports {lane_sel[0]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports {lane_sel[0]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports {lane_sel[0]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports {f_sel[1]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports {f_sel[1]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports {f_sel[1]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports {f_sel[1]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports {f_sel[0]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports {f_sel[0]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports {f_sel[0]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports {f_sel[0]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports {mode_wr}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports {mode_wr}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports {mode_wr}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports {mode_wr}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports {mode_in}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports {mode_in}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports {mode_in}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports {mode_in}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports {data_valid}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports {data_valid}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports {data_valid}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports {data_valid}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[31]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[31]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[31]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[31]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[30]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[30]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[30]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[30]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[29]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[29]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[29]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[29]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[28]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[28]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[28]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[28]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[27]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[27]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[27]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[27]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[26]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[26]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[26]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[26]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[25]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[25]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[25]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[25]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[24]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[24]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[24]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[24]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[23]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[23]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[23]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[23]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[22]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[22]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[22]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[22]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[21]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[21]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[21]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[21]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[20]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[20]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[20]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[20]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[19]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[19]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[19]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[19]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[18]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[18]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[18]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[18]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[17]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[17]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[17]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[17]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[16]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[16]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[16]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[16]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[15]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[15]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[15]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[15]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[14]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[14]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[14]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[14]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[13]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[13]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[13]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[13]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[12]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[12]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[12]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[12]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[11]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[11]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[11]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[11]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[10]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[10]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[10]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[10]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[9]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[9]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[9]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[9]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[8]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[8]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[8]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[8]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[7]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[7]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[7]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[7]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[6]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[6]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[6]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[6]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[5]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[5]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[5]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[5]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[4]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[4]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[4]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[4]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[3]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[3]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[3]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[3]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[2]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[2]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[2]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[2]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[1]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[1]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[1]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[1]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[0]}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[0]}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[0]}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports \
 {digital_data[0]}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports {freeze}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports {freeze}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports {freeze}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports {freeze}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports {test_se}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports {test_se}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports {test_se}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports {test_se}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports {test_si}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports {test_si}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports {test_si}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports {test_si}]
set_driving_cell -rise -min -lib_cell buffd2 -pin Z [get_ports {test_mode}]
set_driving_cell -fall -min -lib_cell buffd2 -pin Z [get_ports {test_mode}]
set_driving_cell -rise -max -lib_cell buffd2 -pin Z [get_ports {test_mode}]
set_driving_cell -fall -max -lib_cell buffd2 -pin Z [get_ports {test_mode}]
###############################################################################
# POCV Information
###############################################################################
