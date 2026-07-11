#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
GEM5_DIR="${PROJECT_DIR}/tools/gem5"

if [[ -f "${GEM5_DIR}/configs/deprecated/example/se.py" ]]; then
    echo "${GEM5_DIR}/configs/deprecated/example/se.py"
    exit 0
fi

if [[ -f "${GEM5_DIR}/configs/example/se.py" ]]; then
    echo "${GEM5_DIR}/configs/example/se.py"
    exit 0
fi

match="$(find "${GEM5_DIR}/configs" -name "se.py" 2>/dev/null | sort | head -n 1 || true)"

if [[ -n "${match}" ]]; then
    echo "${match}"
    exit 0
fi

echo "Could not find se.py under ${GEM5_DIR}/configs" >&2
echo "Check available config scripts with:" >&2
echo "find ${GEM5_DIR}/configs -name '*.py' | grep -i se" >&2
exit 1
