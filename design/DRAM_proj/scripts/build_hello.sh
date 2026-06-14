#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
HELLO_DIR="${PROJECT_DIR}/experiments/hello_gem5"
HELLO_SRC="${HELLO_DIR}/hello.c"
HELLO_STATIC="${HELLO_DIR}/hello_static"
HELLO_DYNAMIC="${HELLO_DIR}/hello"

if ! command -v gcc >/dev/null 2>&1; then
    echo "gcc is required to build ${HELLO_SRC}" >&2
    exit 1
fi

if [[ ! -f "${HELLO_SRC}" ]]; then
    echo "hello source not found: ${HELLO_SRC}" >&2
    exit 1
fi

mkdir -p "${HELLO_DIR}"
rm -f "${HELLO_STATIC}" "${HELLO_DYNAMIC}"

echo "Building static hello workload for gem5..."
if gcc -O2 -static -o "${HELLO_STATIC}" "${HELLO_SRC}"; then
    rm -f "${HELLO_DYNAMIC}"
    echo "Built static guest binary: ${HELLO_STATIC}"
    exit 0
fi

echo
echo "Static link failed; building a dynamic fallback binary instead..."
gcc -O2 -o "${HELLO_DYNAMIC}" "${HELLO_SRC}"
rm -f "${HELLO_STATIC}"
echo "Built dynamic binary: ${HELLO_DYNAMIC}"
echo "Note: gem5 SE usually works best with a static binary."
