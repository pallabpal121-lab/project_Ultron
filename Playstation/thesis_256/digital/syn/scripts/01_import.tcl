# ==============================================================================
# Stage 01: Import Library & RTL
# ==============================================================================

puts "FLOW: ===== Stage 01: Import Library & RTL ====="

set target_library [flow::require_value TARGET_LIBRARY_FILES]
set link_library   [flow::require_value LINK_LIBRARY_FILES]
set rtl_files      [flow::require_value RTL_FILES]

set_app_var target_library $target_library
set_app_var link_library   $link_library

foreach rtl $rtl_files {
    puts "FLOW: Reading Verilog source file: $rtl"
    analyze -format verilog $rtl
}

puts "FLOW: Completed Stage 01: Import"
