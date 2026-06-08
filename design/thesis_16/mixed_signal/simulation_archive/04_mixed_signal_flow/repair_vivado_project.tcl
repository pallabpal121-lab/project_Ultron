# Restore the normal Vivado GUI simulation setup.
# Run this inside the Vivado Tcl Console while the project is open, or run:
# vivado -mode batch -source C:/Users/palla/OneDrive/Desktop/Thesis_2026/04_mixed_signal_flow/repair_vivado_project.tcl C:/Users/palla/OneDrive/Desktop/Thesis_2026/01_vivado/project/asic_16_sensor_project_6.xpr

if {[llength [get_projects -quiet]] == 0} {
    open_project C:/Users/palla/OneDrive/Desktop/Thesis_2026/01_vivado/project/asic_16_sensor_project_6.xpr
}

if {[catch {close_sim -force}]} {
    puts "No active simulation to close."
}

set helper_files [list \
    C:/Users/palla/OneDrive/Desktop/Thesis_2026/04_mixed_signal_flow/vivado/tb_control_capture.v \
    C:/Users/palla/OneDrive/Desktop/Thesis_2026/04_mixed_signal_flow/vivado/tb_pwm_from_adc.v \
]

foreach helper_file $helper_files {
    set matches [get_files -quiet $helper_file]
    if {[llength $matches] > 0} {
        remove_files $matches
        puts "Removed helper simulation file from project: $helper_file"
    }
}

set_property top tb_asic [get_filesets sim_1]
set_property top_lib xil_defaultlib [get_filesets sim_1]
update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

if {[catch {reset_simulation -simset sim_1} err]} {
    puts "Simulation reset skipped: $err"
}

save_project
puts "Vivado simulation restored. Top is now tb_asic."
