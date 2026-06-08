set source_file {C:/Users/palla/OneDrive/Desktop/Thesis_2026/01_vivado/asic.v}
set report_dir {C:/Users/palla/OneDrive/Desktop/Thesis_2026/06_generated_reports/fpga_reports}
file mkdir $report_dir

read_verilog $source_file
synth_design -top asic -part xc7a35tcpg236-1
create_clock -name master_clk -period 10.000 [get_ports clk]
report_utilization -file [file join $report_dir post_synthesis_utilization.rpt]
report_timing_summary -file [file join $report_dir post_synthesis_timing_summary.rpt]

opt_design
place_design
route_design

report_utilization -file [file join $report_dir post_route_utilization.rpt]
report_timing_summary -file [file join $report_dir post_route_timing_summary.rpt]
report_power -file [file join $report_dir post_route_power_estimate.rpt]
write_checkpoint -force [file join $report_dir asic_post_route.dcp]

exit
