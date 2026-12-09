################################################################################
#
# Design name:  asic
#
# Created by icc2 write_sdc on Wed Dec  9 15:36:48 2026
#
################################################################################

set sdc_version 2.1
set_units -time ns -resistance kOhm -capacitance pF -voltage V -current uA

################################################################################
#
# Units
# time_unit               : 1e-09
# resistance_unit         : 1000
# capacitive_load_unit    : 1e-12
# voltage_unit            : 1
# current_unit            : 1e-06
# power_unit              : 1e-12
################################################################################


# Mode: func_ss_m
# Corner: ss_125c
# Scenario: func_ss

# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 76
create_clock -name clk -period 50 -waveform {0 25} [get_ports {clk}]
set_propagated_clock [get_clocks {clk}]
set_load -pin_load 0.05 [get_ports {sensor_sel[15]}]
set_load -pin_load 0.05 [get_ports {sensor_sel[14]}]
set_load -pin_load 0.05 [get_ports {sensor_sel[13]}]
set_load -pin_load 0.05 [get_ports {sensor_sel[12]}]
set_load -pin_load 0.05 [get_ports {sensor_sel[11]}]
set_load -pin_load 0.05 [get_ports {sensor_sel[10]}]
set_load -pin_load 0.05 [get_ports {sensor_sel[9]}]
set_load -pin_load 0.05 [get_ports {sensor_sel[8]}]
set_load -pin_load 0.05 [get_ports {sensor_sel[7]}]
set_load -pin_load 0.05 [get_ports {sensor_sel[6]}]
set_load -pin_load 0.05 [get_ports {sensor_sel[5]}]
set_load -pin_load 0.05 [get_ports {sensor_sel[4]}]
set_load -pin_load 0.05 [get_ports {sensor_sel[3]}]
set_load -pin_load 0.05 [get_ports {sensor_sel[2]}]
set_load -pin_load 0.05 [get_ports {sensor_sel[1]}]
set_load -pin_load 0.05 [get_ports {sensor_sel[0]}]
set_load -pin_load 0.05 [get_ports {pwm_out[3]}]
set_load -pin_load 0.05 [get_ports {pwm_out[2]}]
set_load -pin_load 0.05 [get_ports {pwm_out[1]}]
set_load -pin_load 0.05 [get_ports {pwm_out[0]}]
set_load -pin_load 0.05 [get_ports {test_so}]
# Warning: Libcell power domain derates are skipped!

# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/06_pnr/scripts/run_stage.tcl, line 58
set_timing_derate -early 0.88 -cell_delay -clock [current_design]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/06_pnr/scripts/run_stage.tcl, line 58
set_timing_derate -late 1.12 -cell_delay -clock [current_design]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/06_pnr/scripts/run_stage.tcl, line 58
set_timing_derate -early 0.88 -cell_delay -data [current_design]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/06_pnr/scripts/run_stage.tcl, line 58
set_timing_derate -late 1.12 -cell_delay -data [current_design]
set_timing_derate -early 0.88 -net_delay -clock 
set_timing_derate -late 1.12 -net_delay -clock 
set_timing_derate -early 0.88 -net_delay -data 
set_timing_derate -late 1.12 -net_delay -data 
# Set latency for io paths.
# -origin useful_skew
set_clock_latency -min 0.201931 [get_clocks {clk}]
# -origin useful_skew
set_clock_latency -max 0.256996 [get_clocks {clk}]
# Set propagated on clock sources to avoid removing latency for IO paths.
set_propagated_clock  [get_ports {clk}]
set_clock_uncertainty -setup 0.5 [get_clocks {clk}]
set_clock_uncertainty -hold 0.15 [get_clocks {clk}]
set_clock_transition 0.25 [get_clocks {clk}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 10
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {rst}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 11
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {cfg_wr}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 12
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {lane_sel[1]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 13
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {lane_sel[0]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 14
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {f_sel[1]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 15
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {f_sel[0]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 16
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {mode_wr}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 17
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {mode_in}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 18
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {data_valid}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 19
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[31]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 20
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[30]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 21
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[29]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 22
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[28]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 23
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[27]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 24
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[26]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 25
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[25]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 26
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[24]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 27
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[23]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 28
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[22]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 29
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[21]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 30
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[20]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 31
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[19]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 32
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[18]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 33
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[17]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 34
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[16]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 35
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[15]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 36
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[14]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 37
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[13]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 38
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[12]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 39
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[11]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 40
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[10]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 41
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[9]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 42
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[8]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 43
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[7]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 44
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[6]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 45
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[5]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 46
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[4]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 47
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[3]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 48
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[2]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 49
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[1]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 50
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {digital_data[0]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 51
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {freeze}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 52
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {test_se}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 53
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {test_si}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 54
set_driving_cell -lib_cell buffd2 -pin Z [get_ports {test_mode}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 83
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {rst}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 84
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {cfg_wr}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 85
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {lane_sel[1]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 86
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {lane_sel[0]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 87
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {f_sel[1]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 88
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {f_sel[0]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 89
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {mode_wr}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 90
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {mode_in}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 91
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {data_valid}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 92
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[31]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 93
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[30]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 94
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[29]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 95
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[28]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 96
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[27]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 97
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[26]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 98
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[25]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 99
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[24]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 100
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[23]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 101
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[22]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 102
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[21]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 103
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[20]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 104
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[19]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 105
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[18]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 106
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[17]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 107
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[16]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 108
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[15]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 109
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[14]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 110
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[13]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 111
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[12]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 112
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[11]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 113
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[10]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 114
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[9]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 115
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[8]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 116
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[7]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 117
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[6]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 118
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[5]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 119
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[4]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 120
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[3]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 121
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[2]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 122
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[1]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 123
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[0]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 124
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {freeze}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 128
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[15]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 129
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[14]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 130
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[13]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 131
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[12]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 132
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[11]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 133
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[10]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 134
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[9]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 135
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[8]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 136
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[7]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 137
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[6]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 138
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[5]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 139
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[4]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 140
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[3]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 141
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[2]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 142
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[1]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 143
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[0]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 144
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[3]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 145
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[2]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 146
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[1]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 147
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[0]}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 125
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {test_se}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 126
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {test_si}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 148
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {test_so}]
# /home/user17/Desktop/project_Ultron/Playstation/thesis_16/digital/04_dft/outputs/asic_scan.sdc, line 127
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {test_mode}]
set_max_transition 1.2 [current_design]
