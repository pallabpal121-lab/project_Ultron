#!/bin/bash
set -euo pipefail

CONTAINER_NAME="${CONTAINER_NAME:-iic-osic-tools_xvnc_uid_$(id -u)}"
HOST_DESIGN_DIR="${HOST_DESIGN_DIR:-$HOME/eda/designs/rtl2gds_counter}"
CONTAINER_DESIGN_DIR="/foss/designs/rtl2gds_counter"

if [ ! -d "$HOST_DESIGN_DIR" ]; then
    echo "[ERROR] Design directory not found: $HOST_DESIGN_DIR"
    exit 1
fi

if ! sudo docker ps --format '{{.Names}}' | grep -qx "$CONTAINER_NAME"; then
    echo "[ERROR] Container is not running: $CONTAINER_NAME"
    echo "[HINT] Start it first with:"
    echo "       cd \"$HOME/iic-osic-tools\" && ./start_vnc.sh"
    exit 1
fi

echo "[INFO] Running LibreLane in container $CONTAINER_NAME ..."
sudo docker exec -it "$CONTAINER_NAME" bash -lc "
    cd '$CONTAINER_DESIGN_DIR'
    source /foss/tools/sak/sak-pdk-script.sh sky130A
    librelane counter.json
"

echo "[INFO] Flow finished. Check results in:"
echo "       $HOST_DESIGN_DIR/runs"
