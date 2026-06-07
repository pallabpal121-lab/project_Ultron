#!/bin/bash
set -euo pipefail

TARGET="${1:-all}"
SIM="${SIM:-iverilog}"
CONTAINER_NAME="${CONTAINER_NAME:-iic-osic-tools_xvnc_uid_$(id -u)}"
CONTAINER_DV_DIR="/foss/designs/rtl2gds_counter/dv"

case "$TARGET" in
    lint|sim|formal|all|clean)
        ;;
    *)
        echo "[ERROR] Unknown target: $TARGET"
        echo "[HINT] Use one of: lint sim formal all clean"
        exit 1
        ;;
esac

if ! sudo docker ps --format '{{.Names}}' | grep -qx "$CONTAINER_NAME"; then
    echo "[ERROR] Container is not running: $CONTAINER_NAME"
    echo "[HINT] Start it first with:"
    echo "       cd \"$HOME/iic-osic-tools\" && ./start_vnc.sh"
    exit 1
fi

echo "[INFO] Running DV target '$TARGET' in container $CONTAINER_NAME ..."
sudo docker exec -it "$CONTAINER_NAME" bash -lc "
    cd '$CONTAINER_DV_DIR'
    make '$TARGET' SIM='$SIM'
"
