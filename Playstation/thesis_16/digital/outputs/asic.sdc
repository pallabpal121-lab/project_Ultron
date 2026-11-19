################################################################################
#
# Design name:  asic
#
# Created by icc2 write_sdc on Thu Nov 19 15:49:03 2026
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


# Mode: default
# Corner: default
# Scenario: default

# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 1
create_clock -name clk -period 50000 -waveform {0 25000} [get_ports {clk}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 2
create_clock -name clk_pwm -period 100 -waveform {0 50} [get_ports {clk_pwm}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 4
set_clock_groups -name clk_async -asynchronous -group [get_clocks {clk}] -group \
    [get_clocks {clk_pwm}]
set_propagated_clock [get_clocks {clk}]
set_propagated_clock [get_clocks {clk_pwm}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 10; \
#   /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 11
set_multicycle_path 1 -hold -through [get_pins {u_sensor/mode}]
set_multicycle_path 2 -setup -through [get_pins {u_sensor/mode}]
# Warning: Libcell power domain derates are skipped!

# Set latency for io paths.
# -origin useful_skew
set_clock_latency 0.162563 [get_clocks {clk}]
# -origin useful_skew
set_clock_latency 0.1437 [get_clocks {clk_pwm}]
# Set propagated on clock sources to avoid removing latency for IO paths.
set_propagated_clock  [get_ports {clk}]
set_propagated_clock  [get_ports {clk_pwm}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {rst}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {cfg_wr}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {lane_sel[1]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {lane_sel[0]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {f_sel[1]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {f_sel[0]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {mode_wr}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {mode_in}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {data_valid}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[31]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[30]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[29]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[28]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[27]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[26]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[25]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[24]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[23]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[22]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[21]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[20]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[19]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[18]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[17]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[16]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[15]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[14]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[13]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[12]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[11]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[10]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[9]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[8]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[7]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[6]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[5]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[4]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[3]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[2]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[1]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[0]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {freeze}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[15]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[14]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[13]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[12]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[11]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[10]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[9]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[8]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[7]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[6]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[5]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[4]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[3]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[2]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[1]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[0]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 8
set_output_delay -clock [get_clocks {clk_pwm}] 2 [get_ports {pwm_out[3]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 8
set_output_delay -clock [get_clocks {clk_pwm}] 2 [get_ports {pwm_out[2]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 8
set_output_delay -clock [get_clocks {clk_pwm}] 2 [get_ports {pwm_out[1]}]
# /home/user17/project_Ultron/Playstation/thesis_16/digital/rtl/sta/constraints/asic.sdc, \
#   line 8
set_output_delay -clock [get_clocks {clk_pwm}] 2 [get_ports {pwm_out[0]}]
