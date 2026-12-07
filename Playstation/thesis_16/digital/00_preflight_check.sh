#!/usr/bin/env bash
# ==============================================================================
# Step 00: Preflight Environment, Tools & PDK Validation
# ==============================================================================
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v dc_shell >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi

echo "========================================================================"
echo " [STEP 00] PREFLIGHT ENVIRONMENT & PDK VALIDATION"
echo "========================================================================"
echo "Project Path: $SCRIPT_DIR"
echo "Design:       asic (16-Sensor Reconfigurable Tactile Interface)"
echo "Technology:   SCL 180nm CMOS (4 Metal, 1 Poly)"
echo "------------------------------------------------------------------------"

echo "[1/4] Checking EDA tool binaries in PATH..."
for tool in vcs urg vc_static_shell dc_shell pt_shell tmax stil2verilog icc2_shell StarXtract grdgenxo icv icv_nettran; do
    if command -v "$tool" > /dev/null 2>&1; then
        echo "  [OK] $tool: $(command -v "$tool")"
    else
        echo "  [FAIL] $tool not found in PATH!" >&2
        exit 1
    fi
done

echo "[2/4] Checking SCL 180nm technology libraries..."
LIBS=(
    "$SCRIPT_DIR/00_lib/tsl18fs120_scl_ss.db"
    "$SCRIPT_DIR/00_lib/tsl18fs120_scl_ff.db"
    "$SCRIPT_DIR/00_lib/tsl18fs120_typ.db"
    "$SCRIPT_DIR/00_lib/tsl18fs120_scl.v"
    "$SCRIPT_DIR/00_lib/scl180_ref.ndm"
    "$SCRIPT_DIR/00_lib/scl180_ss_ff.ndm"
    "$SCRIPT_DIR/00_lib/scl180_fill.ndm"
    "$SCRIPT_DIR/07_extraction/config/scl180_4m1l.nxtgrd"
    "/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/digital_pnr_kit/snps/non_rh/4M1L/SCL_4LM.tf"
    "/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/digital_pnr_kit/snps/non_rh/4M1L/SCL_TLUPLUS_4M1L_TYP.tlup"
    "/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180/digital_pnr_kit/snps/non_rh/4M1L/SCL_TLUPLUS_4M1L.map"
)
for lib in "${LIBS[@]}"; do
    if [ -e "$lib" ]; then
        echo "  [OK] $(basename "$lib")"
    else
        echo "  [FAIL] Missing library: $lib" >&2
        exit 1
    fi
done

echo "[3/4] Checking RTL, testbenches, constraints & power intent..."
SRCS=(
    "$SCRIPT_DIR/00_rtl/asic.v"
    "$SCRIPT_DIR/00_dv/testbenches/asic_tb.v"
    "$SCRIPT_DIR/00_constraints/asic.sdc"
    "$SCRIPT_DIR/00_config/asic.upf"
    "$SCRIPT_DIR/00_config/design_setup.tcl"
    "$SCRIPT_DIR/00_config/power_plan.tcl"
)
for src in "${SRCS[@]}"; do
    if [ -f "$src" ]; then
        echo "  [OK] $src"
    else
        echo "  [FAIL] Missing source: $src" >&2
        exit 1
    fi
done

echo "[4/4] Ensuring output and report directories exist..."
mkdir -p "$SCRIPT_DIR/12_outputs" "$SCRIPT_DIR/11_reports"
echo " [STATUS] PREFLIGHT CHECK PASSED."
echo "========================================================================"
