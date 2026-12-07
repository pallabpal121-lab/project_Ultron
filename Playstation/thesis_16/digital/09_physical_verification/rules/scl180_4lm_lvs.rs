// ==============================================================================
// Synopsys IC Validator (ICV) Transistor-Level LVS Runset: SCL 180nm 4M1L CMOS
// Extracts 1.8V NMOS ("N") and PMOS ("P") devices + 4M1L/FEOL connectivity
// and compares against ICV schematic stitched from routed Verilog + foundry CDL.
// ==============================================================================
#include "icv.rh"

library(
    library_name = "asic.gds",
    format       = GDSII,
    cell         = "asic"
);

schematic_net = schematic(
    schematic_file = {{ filename = "asic_sch.netlist", format = ICV }},
    cell           = "asic",
    global_nets    = { "VDD", "VSS" }
);

error_options(
    error_limit_per_check = 1000,
    create_vue_output     = true
);

lvs_options(
    write_ascii_layout_netlist    = true,
    write_ascii_schematic_netlist = true,
    write_ascii_equiv_netlist     = true
);

// Physical Drawing Layers
WN        = assign({{3, 0}});
GC        = assign({{8, 0}});
ACTIVE    = assign({{9, 0}});
XP        = assign({{31, 0}});
XN        = assign({{32, 0}});
CS        = assign({{34, 0}});
M1        = assign({{40, 0}});
V2        = assign({{41, 0}});
M2        = assign({{42, 0}});
V3        = assign({{43, 0}});
M3        = assign({{44, 0}});
TOP_V     = assign({{49, 0}});
TOP_M     = assign({{50, 0}});
DIO_AREA  = assign({{77, 44}});

// Top-level & Stdcell Port Text Labels (Texttype 7 per SCL180 stream map)
M1_TEXT   = assign_text({{40, 7}});
M2_TEXT   = assign_text({{42, 7}});
M3_TEXT   = assign_text({{44, 7}});
TOPM_TEXT = assign_text({{50, 7}});

// Derived Substrate, Active Diffusion, Tap, and Gate Recognition Layers
DIE_EXTENT = cell_extent({ "asic" });
PSUB       = DIE_EXTENT not WN;

N_CHAN    = (GC and ACTIVE) and (XN not WN);
P_CHAN    = (GC and ACTIVE) and (XP and WN);

NSD_ALL   = (ACTIVE and XN) not GC;
PSD_ALL   = (ACTIVE and XP) not GC;

N_SD      = NSD_ALL not WN;
N_TAP     = NSD_ALL and WN;
P_SD      = PSD_ALL and WN;
P_TAP     = PSD_ALL not WN;

POLY      = GC;

// Metal/FEOL Connectivity Graph
cdb = connect(
    {
        { layers = { TOP_M, M3 },         by_layer = TOP_V },
        { layers = { M3, M2 },            by_layer = V3 },
        { layers = { M2, M1 },            by_layer = V2 },
        { layers = { M1, POLY },          by_layer = CS },
        { layers = { POLY, N_CHAN } },
        { layers = { POLY, P_CHAN } },
        { layers = { M1, N_SD },          by_layer = CS },
        { layers = { M1, P_SD },          by_layer = CS },
        { layers = { M1, N_TAP },         by_layer = CS },
        { layers = { M1, P_TAP },         by_layer = CS }
    }
);

cdb_soft = soft_connect(
    connect_sequence = cdb,
    soft_connect_items = {
        { upper_layer = N_TAP, lower_layers = { WN },   include_touch = NONE },
        { upper_layer = P_TAP, lower_layers = { PSUB }, include_touch = NONE }
    }
);

// Attach top-level GDS port/PG text labels ONLY from top cell "asic"
cdb_text = text_net(
    connect_sequence = cdb_soft,
    text_layer_items = {
        { layer = M1,    text_layer = M1_TEXT },
        { layer = M2,    text_layer = M2_TEXT },
        { layer = M3,    text_layer = M3_TEXT },
        { layer = TOP_M, text_layer = TOPM_TEXT }
    },
    use_text = TOP
);

// Device Extraction (1.8V NMOS "N" and PMOS "P")
dev_mtx = init_device_matrix(connect_sequence = cdb_text);

nmos(
    matrix            = dev_mtx,
    device_name       = "N",
    drain             = N_SD,
    gate              = N_CHAN,
    source            = N_SD,
    optional_pins     = {{ device_layer = PSUB, pin_name = "BULK" }},
    recognition_layer = N_CHAN,
    reference_layer   = POLY
);

pmos(
    matrix            = dev_mtx,
    device_name       = "P",
    drain             = P_SD,
    gate              = P_CHAN,
    source            = P_SD,
    optional_pins     = {{ device_layer = WN, pin_name = "BULK" }},
    recognition_layer = P_CHAN,
    reference_layer   = POLY
);

layout_db  = extract_devices(dev_mtx);
layout_net = netlist(layout_db);

cmp = init_compare_matrix();
merge_parallel(state = cmp, device_type = NMOS, device_names = { "N" });
merge_parallel(state = cmp, device_type = PMOS, device_names = { "P" });
check_property(
    state               = cmp,
    device_type         = NMOS,
    device_names        = { "N" },
    property_tolerances = {
        { property = "l", tolerance = [-2.0, +2.0], tolerance_type = RELATIVE },
        { property = "w", tolerance = [-2.0, +2.0], tolerance_type = RELATIVE }
    }
);
check_property(
    state               = cmp,
    device_type         = PMOS,
    device_names        = { "P" },
    property_tolerances = {
        { property = "l", tolerance = [-2.0, +2.0], tolerance_type = RELATIVE },
        { property = "w", tolerance = [-2.0, +2.0], tolerance_type = RELATIVE }
    }
);
compare(
    state                 = cmp,
    schematic             = schematic_net,
    layout                = layout_net,
    case_sensitive        = { NET_PORT, DEVICE_NAME },
    top_cell_ports_static = NAME_MATCHED,
    push_down_pins        = true,
    multiply_width        = true
);
