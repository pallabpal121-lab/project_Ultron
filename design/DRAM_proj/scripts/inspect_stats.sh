#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
stats_file="${1:-${PROJECT_DIR}/outputs/hello_gem5/stats.txt}"

if [[ ! -f "${stats_file}" ]]; then
    echo "stats file not found: ${stats_file}" >&2
    exit 1
fi

echo "Inspecting: ${stats_file}"
echo
grep -i "simInsts\|simTicks\|ipc\|numCycles\|cache\|miss\|memory" "${stats_file}" || true
echo
echo "Common files near stats.txt:"
stats_dir="$(dirname "${stats_file}")"
ls -1 "${stats_dir}" || true
