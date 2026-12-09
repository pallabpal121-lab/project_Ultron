#!/usr/bin/env bash
# ==============================================================================
# Step 05b: Interactive Chip Layout Viewer (Digital asic + Analog analog_afe)
# Imports mixed_signal_top.gds into OpenAccess with SCL180 foundry layers and
# opens the full mixed-signal layout in Synopsys Custom Compiler.
# ==============================================================================
set -euo pipefail

STEP05_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MS_DIR="$(dirname "$STEP05_DIR")"
REPO_ROOT="$(cd "$MS_DIR/../../.." && pwd)"

if [ -f "$REPO_ROOT/source_eda.sh" ] && ! command -v custom_compiler >/dev/null 2>&1; then
    source "$REPO_ROOT/source_eda.sh" > /dev/null 2>&1
fi

GDS_FILE="$STEP05_DIR/mixed_signal_top.gds"
OA_DIR="$STEP05_DIR/oa_view"
SCL180_PDK_DIR="${SCL180_PDK:-/home/user17/Synopsys/SCLPDK_V3.0_KIT/scl180}"
SCL_TECH_DIR="$SCL180_PDK_DIR/pdk/cdns/sclpdk_v3/HOTCODE/amslibs/cds_oa/cdslibs/ts18scl/devices/ts018_oa_compana_4M1L/rev2.0/ref_libs/ts018_scl_prim"
LAYER_MAP="$SCL_TECH_DIR/ts018_scl_prim.layermap"
DISPLAY_DRF="$SCL180_PDK_DIR/pdk/cdns/sclpdk_v3/HOTCODE/amslibs/cds_oa/etc/display.drf"

if [ ! -f "$GDS_FILE" ]; then
    echo "ERROR: Missing $GDS_FILE. Run 'make gds' first." >&2
    exit 1
fi

rm -rf "$OA_DIR/thesis16_ms"
mkdir -p "$OA_DIR"

cat > "$OA_DIR/lib.defs" <<EOF
DEFINE ts018_scl_prim $SCL_TECH_DIR
DEFINE thesis16_ms $OA_DIR/thesis16_ms
EOF
cp -f "$DISPLAY_DRF" "$OA_DIR/display.drf"

echo "[INFO] Importing mixed_signal_top.gds (asic + analog_afe) into OpenAccess..."
importStream \
    -lib thesis16_ms \
    -libPath "$OA_DIR/thesis16_ms" \
    -libDefFile "$OA_DIR/lib.defs" \
    -techRefs ts018_scl_prim \
    -layerMap "$LAYER_MAP" \
    -gds "$GDS_FILE" > "$OA_DIR/importStream.log" 2>&1

echo "[INFO] Launching Synopsys Custom Compiler on mixed_signal_top/layout..."
echo "[TIP]  Inside the layout window: press 'f' to fit view, 'Shift+F' to display all cell internals, 'Ctrl+F' to collapse."
cd "$OA_DIR"
custom_compiler -libDefFile "$OA_DIR/lib.defs" -command "de::open thesis16_ms/mixed_signal_top/layout"
