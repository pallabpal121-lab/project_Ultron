# Power Plan Script for SCL 180nm / Standard Cells
# Creates horizontal M1 power & ground rails, M2/M3 PG Ring, and margin M2 mesh straps

# 1. Define supply nets and top-level ports
catch { create_net -power VDD }
catch { create_net -ground VSS }

if {[get_ports -quiet VDD] eq ""} { create_port -direction inout VDD }
if {[get_ports -quiet VSS] eq ""} { create_port -direction inout VSS }

catch { connect_net VDD [get_ports -quiet VDD] }
catch { connect_net VSS [get_ports -quiet VSS] }

# 2. Connect supply pins of all standard cell instances
catch { connect_pg_net -net VDD [get_pins -quiet -hierarchical */VDD] }
catch { connect_pg_net -net VSS [get_pins -quiet -hierarchical */VSS] }

# 3. Clean up any existing PG strategies/patterns before defining new ones
catch { remove_pg_strategies -all }
catch { remove_pg_patterns -all }

# 4. Query core bounding box
set core_bbox [get_attribute [get_core_area] bbox]
set c_llx [lindex [lindex $core_bbox 0] 0]
set c_lly [lindex [lindex $core_bbox 0] 1]
set c_urx [lindex [lindex $core_bbox 1] 0]
set c_ury [lindex [lindex $core_bbox 1] 1]

# Power ring bounds
set ring_llx [expr {$c_llx - 3.0}]
set ring_lly [expr {$c_lly - 3.0}]
set ring_urx [expr {$c_urx + 3.0}]
set ring_ury [expr {$c_ury + 3.0}]

# 5. Create Power Ring surrounding core (M2 vertical, M3 horizontal)
create_pg_ring_pattern ring_pattern \
    -horizontal_layer M3 -horizontal_width 1.2 -horizontal_spacing 0.6 \
    -vertical_layer M2 -vertical_width 1.2 -vertical_spacing 0.6
set_pg_strategy ring_strategy -pattern {{name: ring_pattern}{nets: VDD VSS}} -core

# 6. Create Vertical M2 Mesh Straps reaching M3 ring
create_pg_mesh_pattern mesh_pattern \
    -layers {{{vertical_layer: M2}{width: 0.56}{spacing: interleaving}{pitch: 60.0}{offset: 15.0}}}
set_pg_strategy mesh_strategy -pattern {{name: mesh_pattern}{nets: VDD VSS}} \
    -polygon [list [list $ring_llx $ring_lly] [list $ring_urx $ring_lly] [list $ring_urx $ring_ury] [list $ring_llx $ring_ury]]

# 7. Create Standard Cell Rail Pattern on Metal 1
create_pg_std_cell_conn_pattern std_cell_rail_pat -layers {M1}
set_pg_strategy std_cell_rail_strat -pattern {{name: std_cell_rail_pat}{nets: VDD VSS}} -core

# 8. Compile strategies together to connect rings, mesh straps, and std cell rails
compile_pg -strategies {ring_strategy mesh_strategy std_cell_rail_strat}

# 9. Create physical terminals on M3 ring for VDD and VSS ports
set existing_pg_terms [get_terminals -quiet -of_objects [get_ports -quiet {VDD VSS}]]
if {[sizeof_collection $existing_pg_terms] > 0} {
    remove_terminals $existing_pg_terms
}
create_terminal -port [get_ports -quiet VDD] -layer M3 -boundary [list [list $c_llx $c_ury] [list [expr {$c_llx + 2.0}] [expr {$c_ury + 1.2}]]]
create_terminal -port [get_ports -quiet VSS] -layer M3 -boundary [list [list $c_llx $ring_lly] [list [expr {$c_llx + 2.0}] [expr {$ring_lly + 1.2}]]]

# 10. Verify PG connectivity
catch { check_pg_connectivity }




