# ==============================================================================
# Synopsys IC Compiler II Flow Script Template (SCL 180nm)
# File: icc2_template.tcl
# ==============================================================================

set DESIGN_NAME "asic_256"
set SCL_LIB_DIR "/home/user17/project_Ultron/Playstation/thesis_256/digital/lib"
set TECH_FILE   "/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/digital_pnr_kit/snps/non_rh/4M1L/SCL_4LM.tf"
set REF_LIB     [file join $SCL_LIB_DIR "scl180_ref.ndm"]

# 1. Create Workspace Design Library
create_lib -technology $TECH_FILE -ref_libs [list $REF_LIB] work/${DESIGN_NAME}_icc2.ndm
read_verilog -top $DESIGN_NAME "/home/user17/project_Ultron/Playstation/thesis_256/digital/outputs/asic_256_synth.v"
link_block

# 2. Timing & Power Setup
read_sdc "/home/user17/project_Ultron/Playstation/thesis_256/digital/outputs/asic_256_synth.sdc"

# 3. Floorplan
initialize_floorplan -core_utilization 0.65 -core_offset 15.0
place_pins -ports [get_ports *]

# 4. Placement & Optimization
place_opt

# 5. Clock Tree Synthesis (CTS)
clock_opt

# 6. Routing
route_auto
route_opt

# 7. Physical Verification & Export
check_lvs > reports/icc2_lvs.rpt
check_drc > reports/icc2_drc.rpt

write_gds -design $DESIGN_NAME outputs/${DESIGN_NAME}_routed.gds
write_def outputs/${DESIGN_NAME}_routed.def
write_verilog outputs/${DESIGN_NAME}_routed.v

save_block
exit
