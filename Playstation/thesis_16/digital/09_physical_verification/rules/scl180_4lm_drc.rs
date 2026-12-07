// ==============================================================================
// Synopsys IC Validator (ICV) Foundry DRC Runset: SCL 180nm 4M1L CMOS
// Rule thresholds transcribed from PDK DRC_TS18SL_SCL_CALIBRE & SCL_4LM.tf
// ==============================================================================
#include "icv.rh"

library(
    library_name = "asic.gds",
    format       = GDSII,
    cell         = "asic"
);

error_options(
    error_limit_per_check = 1000,
    create_vue_output     = true
);

// Layer Assignments (SCL180 4M1L GDSII Layer/Datatype Map)
WN     = assign({{3, 0}});
GC     = assign({{8, 0}});
ACTIVE = assign({{9, 0}});
XP     = assign({{31, 0}});
XN     = assign({{32, 0}});
CS     = assign({{34, 0}});
M1     = assign({{40, 0}});
V2     = assign({{41, 0}});
M2     = assign({{42, 0}});
V3     = assign({{43, 0}});
M3     = assign({{44, 0}});
TOP_V  = assign({{49, 0}});
TOP_M  = assign({{50, 0}});

// Derived Geometry & Wide-Metal Masks
GATE   = GC and ACTIVE;
NSD_P  = (ACTIVE and XN) not GC;
PSD_N  = (ACTIVE and XP) not GC;
WIDE_M1 = size(size(M1, -5.0), 5.0);
WIDE_M2 = size(size(M2, -5.0), 5.0);
WIDE_M3 = size(size(M3, -5.0), 5.0);
WIDE_TM = size(size(TOP_M, -5.0), 5.0);

// ------------------------------------------------------------------------------
// 1. N-Well (WN) Rules
// ------------------------------------------------------------------------------
{ @"WN.W.1: WN minimum width < 0.86 um";
    internal1(WN, distance < 0.86, extension = RADIAL);
}
{ @"WN.S.1: WN minimum spacing < 0.60 um";
    external1(WN, distance < 0.60, extension = RADIAL);
}

// ------------------------------------------------------------------------------
// 2. Active Area (ACTIVE / AA) Rules
// ------------------------------------------------------------------------------
{ @"AA.W.1: ACTIVE minimum width < 0.22 um";
    internal1(ACTIVE, distance < 0.22, extension = RADIAL);
}
{ @"AA.S.1: ACTIVE minimum spacing < 0.28 um";
    external1(ACTIVE, distance < 0.28, extension = RADIAL);
}
{ @"AA.A.1: ACTIVE minimum area < 0.202 um^2";
    area(ACTIVE, value < 0.202);
}

// ------------------------------------------------------------------------------
// 3. Poly (GC) Rules
// ------------------------------------------------------------------------------
{ @"GC.W.8: GC minimum width < 0.18 um";
    internal1(GC, distance < 0.18, extension = RADIAL);
}
{ @"GC.S.3: GC minimum spacing < 0.25 um";
    external1(GC, distance < 0.25, extension = RADIAL);
}
{ @"GC.X.2: GC end-cap extension beyond ACTIVE < 0.22 um";
    enclose(ACTIVE, GC, distance < 0.22, extension = NONE);
}

// ------------------------------------------------------------------------------
// 4. Implant (XP / XN) Width & Spacing Rules
// ------------------------------------------------------------------------------
{ @"XP.W.1: XP minimum width < 0.44 um";
    internal1(XP, distance < 0.44, extension = RADIAL);
}
{ @"XP.S.1: XP minimum spacing < 0.44 um";
    external1(XP, distance < 0.44, extension = RADIAL);
}
{ @"XN.W.1: XN minimum width < 0.44 um";
    internal1(XN, distance < 0.44, extension = RADIAL);
}
{ @"XN.S.1: XN minimum spacing < 0.44 um";
    external1(XN, distance < 0.44, extension = RADIAL);
}
{ @"AA.N.4: XP and XN implant overlap not allowed";
    XP and XN;
}

// ------------------------------------------------------------------------------
// 5. Contact (CS) Rules
// ------------------------------------------------------------------------------
{ @"CS.W.1: CS exact size != 0.22 x 0.22 um";
    not_rectangles(CS, sides = { == 0.22, == 0.22 });
}
{ @"CS.S.1: CS minimum spacing < 0.25 um";
    external1(CS, distance < 0.25, extension = RADIAL);
}
{ @"M1.E.1: CS must be enclosed by M1 by >= 0.005 um";
    enclose(CS, M1, distance < 0.005, extension = RADIAL) or (CS not M1);
}

// ------------------------------------------------------------------------------
// 6. Metal1 (M1) & Via2 (V2) Rules
// ------------------------------------------------------------------------------
{ @"M1.W.1: M1 minimum width < 0.23 um";
    internal1(M1, distance < 0.23, extension = RADIAL);
}
{ @"M1.S.1: M1 minimum spacing < 0.23 um";
    external1(M1, distance < 0.23, extension = RADIAL);
}
{ @"M1.S.2: Wide M1 (>10um) minimum spacing < 0.60 um";
    external2(WIDE_M1, M1, distance < 0.60, extension = RADIAL);
}
{ @"M1.A.1: M1 minimum area < 0.202 um^2";
    area(M1, value < 0.202);
}
{ @"V2.W.1: V2 exact size != 0.26 x 0.26 um";
    not_rectangles(V2, sides = { == 0.26, == 0.26 });
}
{ @"V2.S.1: V2 minimum spacing < 0.26 um";
    external1(V2, distance < 0.26, extension = RADIAL);
}
{ @"V2.E.1: M1 enclosure of V2 < 0.01 um";
    enclose(V2, M1, distance < 0.01, extension = RADIAL) or (V2 not M1);
}
{ @"M2.E.1: M2 enclosure of V2 < 0.01 um";
    enclose(V2, M2, distance < 0.01, extension = RADIAL) or (V2 not M2);
}

// ------------------------------------------------------------------------------
// 7. Metal2 (M2) & Via3 (V3) Rules
// ------------------------------------------------------------------------------
{ @"M2.W.1: M2 minimum width < 0.28 um";
    internal1(M2, distance < 0.28, extension = RADIAL);
}
{ @"M2.S.1: M2 minimum spacing < 0.28 um";
    external1(M2, distance < 0.28, extension = RADIAL);
}
{ @"M2.S.2: Wide M2 (>10um) minimum spacing < 0.60 um";
    external2(WIDE_M2, M2, distance < 0.60, extension = RADIAL);
}
{ @"M2.A.1: M2 minimum area < 0.202 um^2";
    area(M2, value < 0.202);
}
{ @"V3.W.1: V3 exact size != 0.26 x 0.26 um";
    not_rectangles(V3, sides = { == 0.26, == 0.26 });
}
{ @"V3.S.1: V3 minimum spacing < 0.26 um";
    external1(V3, distance < 0.26, extension = RADIAL);
}
{ @"V3.E.1: M2 enclosure of V3 < 0.01 um";
    enclose(V3, M2, distance < 0.01, extension = RADIAL) or (V3 not M2);
}
{ @"M3.E.1: M3 enclosure of V3 < 0.01 um";
    enclose(V3, M3, distance < 0.01, extension = RADIAL) or (V3 not M3);
}

// ------------------------------------------------------------------------------
// 8. Metal3 (M3), Top Via (TOP_V), & Top Metal (TOP_M) Rules
// ------------------------------------------------------------------------------
{ @"M3.W.1: M3 minimum width < 0.28 um";
    internal1(M3, distance < 0.28, extension = RADIAL);
}
{ @"M3.S.1: M3 minimum spacing < 0.28 um";
    external1(M3, distance < 0.28, extension = RADIAL);
}
{ @"M3.S.2: Wide M3 (>10um) minimum spacing < 0.60 um";
    external2(WIDE_M3, M3, distance < 0.60, extension = RADIAL);
}
{ @"M3.A.1: M3 minimum area < 0.202 um^2";
    area(M3, value < 0.202);
}
{ @"VL.W.1: TOP_V exact size != 0.36 x 0.36 um";
    not_rectangles(TOP_V, sides = { == 0.36, == 0.36 });
}
{ @"VL.S.1: TOP_V minimum spacing < 0.35 um";
    external1(TOP_V, distance < 0.35, extension = RADIAL);
}
{ @"VL.E.1: M3 enclosure of TOP_V < 0.01 um";
    enclose(TOP_V, M3, distance < 0.01, extension = RADIAL) or (TOP_V not M3);
}
{ @"ML.E.1: TOP_M enclosure of TOP_V < 0.09 um";
    enclose(TOP_V, TOP_M, distance < 0.09, extension = RADIAL) or (TOP_V not TOP_M);
}
{ @"ML.W.1: TOP_M minimum width < 0.44 um";
    internal1(TOP_M, distance < 0.44, extension = RADIAL);
}
{ @"ML.S.1: TOP_M minimum spacing < 0.46 um";
    external1(TOP_M, distance < 0.46, extension = RADIAL);
}
{ @"ML.S.2: Wide TOP_M (>10um) minimum spacing < 0.60 um";
    external2(WIDE_TM, TOP_M, distance < 0.60, extension = RADIAL);
}
{ @"ML.A.1: TOP_M minimum area < 0.562 um^2";
    area(TOP_M, value < 0.562);
}

// ------------------------------------------------------------------------------
// 9. Manufacturing Grid Check (0.005 um across all physical layers)
// ------------------------------------------------------------------------------
{ @"GRID.1: M1/M2/M3/TOP_M/V2/V3/TOP_V off 0.005 um grid";
    off_grid(M1, 0.005) or off_grid(M2, 0.005) or off_grid(M3, 0.005) or
    off_grid(TOP_M, 0.005) or off_grid(V2, 0.005) or off_grid(V3, 0.005) or off_grid(TOP_V, 0.005);
}
