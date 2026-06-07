read_liberty sky130_fd_sc_hd__tt_025C_1v80.lib

read_verilog counter_sky130_netlist.v

link_design counter

read_sdc counter.sdc

report_checks

report_tns

report_wns
