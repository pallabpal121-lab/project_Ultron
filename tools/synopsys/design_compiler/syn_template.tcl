# ==============================================================================
# Synopsys Design Compiler Synthesis TCL Template (SCL 180nm)
# File: syn_template.tcl
# ==============================================================================

set DESIGN_NAME "asic_256"
set SCL_LIB_DIR "/home/user17/project_Ultron/Playstation/thesis_256/digital/lib"

# Technology Libraries
set target_library [list [file join $SCL_LIB_DIR "tsl18fs120_scl_ss.db"]]
set link_library   [concat "*" $target_library [list [file join $SCL_LIB_DIR "tsl18fs120_scl_ff.db"] [file join $SCL_LIB_DIR "tsl18fs120_typ.db"]]]

# Read RTL Design
analyze -format verilog [list "/home/user17/project_Ultron/Playstation/thesis_256/digital/rtl/asic_256.v"]
elaborate $DESIGN_NAME
current_design $DESIGN_NAME
link

# Constraints
read_sdc "/home/user17/project_Ultron/Playstation/thesis_256/digital/sta/constraints/asic_256.sdc"

# Synthesis Optimization
check_design > reports/check_design.rpt
check_timing > reports/check_timing.rpt
compile_ultra -scan

# Reports & Netlist Outputs
report_qor    > reports/qor.rpt
report_timing > reports/timing.rpt
report_area   > reports/area.rpt
report_power  > reports/power.rpt

write_file -format verilog -hierarchy -output outputs/${DESIGN_NAME}_synth.v
write_file -format ddc     -hierarchy -output outputs/${DESIGN_NAME}_synth.ddc
write_sdc outputs/${DESIGN_NAME}_synth.sdc

exit
