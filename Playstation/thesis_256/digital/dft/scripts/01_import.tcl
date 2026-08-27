# ==============================================================================
# Stage 01: Import Libraries & RTL Sources
# ==============================================================================

puts "FLOW: ===== Stage 01: Import Libraries & RTL Sources ====="

flow::source_hook PRE_IMPORT_SCRIPT

set target_library [flow::require_value TARGET_LIBRARY_FILES]
set link_library   [flow::require_value LINK_LIBRARY_FILES]
set rtl_files      [flow::require_value RTL_FILES]

set_app_var target_library $target_library
set_app_var link_library   $link_library

foreach rtl $rtl_files {
    puts "FLOW: Analyzing Verilog RTL source file: $rtl"
    analyze -format verilog $rtl
}

flow::source_hook POST_IMPORT_SCRIPT

puts "FLOW: Completed Stage 01: Import"
