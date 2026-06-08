#!/bin/bash
set -euo pipefail

CONTAINER_NAME="${CONTAINER_NAME:-iic-osic-tools_xvnc_uid_$(id -u)}"
HOST_DESIGN_DIR="${HOST_DESIGN_DIR:-$PWD}"
CONTAINER_DESIGN_DIR="/foss/designs/librelane_counter_reference"

if [ ! -d "$HOST_DESIGN_DIR" ]; then
    echo "[ERROR] Design directory not found: $HOST_DESIGN_DIR"
    exit 1
fi

if ! sudo docker ps --format '{{.Names}}' | grep -qx "$CONTAINER_NAME"; then
    echo "[ERROR] Container is not running: $CONTAINER_NAME"
    echo "[HINT] Start it first from the IIC-OSIC-TOOLS checkout with ./start_vnc.sh"
    exit 1
fi

echo "[INFO] Running LibreLane in container $CONTAINER_NAME ..."
sudo docker exec -it "$CONTAINER_NAME" bash -lc "
    mkdir -p '$CONTAINER_DESIGN_DIR'
    cd '$CONTAINER_DESIGN_DIR'
    source /foss/tools/sak/sak-pdk-script.sh sky130A
    librelane counter.json
"

echo "[INFO] Flow finished. Check results in:"
echo "       $HOST_DESIGN_DIR/runs"
