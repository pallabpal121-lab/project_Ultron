################################################################################
#
# Design name:  asic_256
#
# Created by icc2 write_sdc on Tue Sep 29 15:46:18 2026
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

# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 1
create_clock -name clk -period 50000 -waveform {0 25000} [get_ports {clk}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 2
create_clock -name clk_pwm -period 100 -waveform {0 50} [get_ports {clk_pwm}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 4
set_clock_groups -name clk_1 -asynchronous -group [get_clocks {clk}] -group \
    [get_clocks {clk_pwm}]
set_propagated_clock [get_clocks {clk}]
set_propagated_clock [get_clocks {clk_pwm}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 9; \
#   /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 10
set_multicycle_path 1 -hold -through [get_pins {u_sensor/mode[1] \
    u_sensor/mode[0]}]
set_multicycle_path 2 -setup -through [get_pins {u_sensor/mode[1] \
    u_sensor/mode[0]}]
# Warning: Libcell power domain derates are skipped!

# Set latency for io paths.
# -origin useful_skew
set_clock_latency 0.152245 [get_clocks {clk}]
# Set propagated on clock sources to avoid removing latency for IO paths.
set_propagated_clock  [get_ports {clk}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {rst}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {cfg_wr}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {lane_sel[3]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {lane_sel[2]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {lane_sel[1]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {lane_sel[0]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {f_sel[3]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {f_sel[2]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {f_sel[1]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {f_sel[0]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {mode_wr}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {mode_in[1]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {mode_in[0]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {data_valid}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[127]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[126]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[125]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[124]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[123]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[122]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[121]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[120]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[119]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[118]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[117]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[116]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[115]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[114]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[113]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[112]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[111]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[110]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[109]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[108]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[107]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[106]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[105]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[104]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[103]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[102]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[101]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[100]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[99]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[98]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[97]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[96]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[95]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[94]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[93]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[92]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[91]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[90]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[89]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[88]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[87]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[86]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[85]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[84]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[83]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[82]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[81]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[80]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[79]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[78]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[77]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[76]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[75]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[74]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[73]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[72]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[71]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[70]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[69]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[68]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[67]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[66]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[65]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[64]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[63]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[62]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[61]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[60]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[59]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[58]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[57]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[56]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[55]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[54]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[53]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[52]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[51]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[50]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[49]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[48]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[47]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[46]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[45]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[44]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[43]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[42]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[41]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[40]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[39]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[38]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[37]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[36]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[35]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[34]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[33]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[32]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[31]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[30]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[29]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[28]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[27]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[26]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[25]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[24]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[23]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[22]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[21]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[20]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[19]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[18]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[17]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[16]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[15]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[14]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[13]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[12]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[11]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[10]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[9]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[8]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[7]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[6]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[5]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[4]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[3]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[2]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[1]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {digital_data[0]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 6
set_input_delay -clock [get_clocks {clk}] 2 [get_ports {freeze}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[255]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[254]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[253]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[252]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[251]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[250]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[249]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[248]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[247]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[246]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[245]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[244]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[243]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[242]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[241]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[240]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[239]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[238]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[237]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[236]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[235]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[234]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[233]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[232]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[231]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[230]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[229]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[228]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[227]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[226]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[225]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[224]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[223]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[222]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[221]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[220]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[219]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[218]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[217]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[216]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[215]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[214]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[213]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[212]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[211]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[210]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[209]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[208]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[207]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[206]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[205]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[204]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[203]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[202]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[201]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[200]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[199]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[198]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[197]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[196]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[195]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[194]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[193]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[192]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[191]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[190]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[189]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[188]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[187]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[186]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[185]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[184]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[183]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[182]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[181]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[180]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[179]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[178]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[177]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[176]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[175]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[174]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[173]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[172]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[171]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[170]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[169]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[168]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[167]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[166]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[165]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[164]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[163]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[162]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[161]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[160]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[159]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[158]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[157]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[156]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[155]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[154]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[153]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[152]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[151]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[150]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[149]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[148]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[147]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[146]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[145]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[144]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[143]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[142]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[141]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[140]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[139]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[138]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[137]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[136]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[135]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[134]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[133]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[132]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[131]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[130]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[129]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[128]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[127]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[126]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[125]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[124]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[123]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[122]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[121]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[120]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[119]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[118]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[117]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[116]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[115]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[114]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[113]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[112]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[111]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[110]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[109]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[108]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[107]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[106]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[105]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[104]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[103]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[102]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[101]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[100]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[99]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[98]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[97]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[96]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[95]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[94]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[93]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[92]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[91]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[90]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[89]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[88]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[87]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[86]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[85]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[84]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[83]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[82]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[81]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[80]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[79]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[78]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[77]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[76]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[75]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[74]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[73]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[72]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[71]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[70]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[69]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[68]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[67]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[66]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[65]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[64]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[63]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[62]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[61]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[60]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[59]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[58]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[57]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[56]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[55]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[54]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[53]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[52]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[51]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[50]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[49]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[48]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[47]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[46]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[45]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[44]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[43]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[42]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[41]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[40]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[39]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[38]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[37]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[36]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[35]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[34]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[33]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[32]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[31]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[30]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[29]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[28]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[27]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[26]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[25]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[24]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[23]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[22]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[21]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[20]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[19]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[18]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[17]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[16]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[15]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[14]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[13]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[12]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[11]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[10]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[9]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[8]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[7]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[6]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[5]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[4]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[3]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[2]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[1]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {sensor_sel[0]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[15]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[14]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[13]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[12]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[11]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[10]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[9]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[8]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[7]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[6]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[5]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[4]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[3]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[2]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[1]}]
# /home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc, \
#   line 7
set_output_delay -clock [get_clocks {clk}] 2 [get_ports {pwm_out[0]}]
