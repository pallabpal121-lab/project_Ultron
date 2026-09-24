#!/usr/bin/env bash
# ==============================================================================
# Script: run_vcs.sh
# Purpose: Compile and execute RTL simulation with Synopsys VCS
# ==============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [ -f "$SCRIPT_DIR/../../source_eda.sh" ]; then
    source "$SCRIPT_DIR/../../source_eda.sh" >/dev/null
fi

export VCS_TARGET_ARCH=linux64
mkdir -p work logs

echo "=========================================================================="
echo " Compiling with Synopsys VCS (W-2024.09_Full64)"
echo "=========================================================================="

vcs -full64 \
    -sverilog +v2k \
    -debug_access+all -kdb -lca \
    +vcs+lic+wait \
    -l logs/vcs_compile.log \
    -o work/simv \
    "$@"

if [ -f work/simv ]; then
    echo "[INFO] Running simulation..."
    ./work/simv -l logs/vcs_run.log
fi
