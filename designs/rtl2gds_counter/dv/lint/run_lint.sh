#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RTL_FILE="${SCRIPT_DIR}/../../counter.v"

echo "[INFO] Running multi-linter RTL checks on ${RTL_FILE}"
sak-vlint -a "${RTL_FILE}"
