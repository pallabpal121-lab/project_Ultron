#!/usr/bin/env bash
# ==============================================================================
# Step 00: Preflight Environment & PDK Library Validation
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "/home/user17/project_Ultron/source_eda.sh" ]; then
    source "/home/user17/project_Ultron/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 00] PREFLIGHT ENVIRONMENT & PDK VALIDATION"
echo "========================================================================"
echo "Project Path: $SCRIPT_DIR"
echo "Design:       asic_256 (256-sensor reconfigurable tactile interface)"
echo "Technology:   SCL 180nm CMOS (4 Metal, 1 Poly)"
echo "License Svr:  27020@14.139.1.126 (SNPS), 5280@14.139.1.126 (LM)"
echo "------------------------------------------------------------------------"

# 1. Check EDA tool binaries
echo "[1/4] Checking EDA tool binaries in PATH..."
TOOLS=(vcs dc_shell pt_shell icc2_shell tmax starrc_shell icv)
for tool in "${TOOLS[@]}"; do
    if command -v "$tool" > /dev/null 2>&1; then
        echo "  [OK] $tool: $(command -v "$tool")"
    else
        echo "  [FAIL] $tool not found in PATH!"
        exit 1
    fi
done

# 2. Check SCL 180nm Reference Libraries
echo "[2/4] Checking SCL 180nm technology libraries (.db, .ndm, .tf, .tlup)..."
LIBS=(
    "$SCRIPT_DIR/lib/tsl18fs120_scl_ss.db"
    "$SCRIPT_DIR/lib/tsl18fs120_scl_ff.db"
    "$SCRIPT_DIR/lib/tsl18fs120_typ.db"
    "$SCRIPT_DIR/lib/scl180_ref.ndm"
    "/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/digital_pnr_kit/snps/non_rh/4M1L/SCL_4LM.tf"
    "/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/digital_pnr_kit/snps/non_rh/4M1L/SCL_TLUPLUS_4M1L_TYP.tlup"
    "/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/stdcell/fs120/4M1IL/gds/scl18fs120.gds"
)
for lib in "${LIBS[@]}"; do
    if [ -f "$lib" ] || [ -d "$lib" ]; then
        echo "  [OK] $(basename "$lib")"
    else
        echo "  [FAIL] Missing library: $lib"
        exit 1
    fi
done

# 3. Check RTL Sources & Testbenches
echo "[3/4] Checking RTL and testbench files..."
SRCS=(
    "$SCRIPT_DIR/rtl/asic_256.v"
    "$SCRIPT_DIR/dv/testbenches/asic_256_tb.v"
    "$SCRIPT_DIR/sta/constraints/asic_256.sdc"
)
for src in "${SRCS[@]}"; do
    if [ -f "$src" ]; then
        echo "  [OK] $(basename "$src")"
    else
        echo "  [FAIL] Missing source: $src"
        exit 1
    fi
done

# 4. Check Directory Structure
echo "[4/4] Ensuring workspace output and report directories exist..."
mkdir -p "$SCRIPT_DIR/outputs" "$SCRIPT_DIR/reports" "$SCRIPT_DIR/logs"

echo "------------------------------------------------------------------------"
echo " [STATUS] PREFLIGHT CHECK PASSED - All tools and libraries ready."
echo "========================================================================"
