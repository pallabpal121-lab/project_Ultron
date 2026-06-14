#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
CACHE_DIR="${PROJECT_DIR}/experiments/simple_cache_test"
CACHE_SRC="${CACHE_DIR}/cache_test.c"
CACHE_STATIC="${CACHE_DIR}/cache_test_static"
CACHE_DYNAMIC="${CACHE_DIR}/cache_test"

if ! command -v gcc >/dev/null 2>&1; then
    echo "gcc is required to build ${CACHE_SRC}" >&2
    exit 1
fi

if [[ ! -f "${CACHE_SRC}" ]]; then
    echo "cache test source not found: ${CACHE_SRC}" >&2
    exit 1
fi

mkdir -p "${CACHE_DIR}"
rm -f "${CACHE_STATIC}" "${CACHE_DYNAMIC}"

echo "Building static cache-test workload for gem5..."
if gcc -O2 -std=c11 -static -o "${CACHE_STATIC}" "${CACHE_SRC}"; then
    rm -f "${CACHE_DYNAMIC}"
    echo "Built static cache-test binary: ${CACHE_STATIC}"
    exit 0
fi

echo
echo "Static link failed; building a dynamic fallback binary instead..."
gcc -O2 -std=c11 -o "${CACHE_DYNAMIC}" "${CACHE_SRC}"
rm -f "${CACHE_STATIC}"
echo "Built dynamic cache-test binary: ${CACHE_DYNAMIC}"
echo "Note: a static guest binary is preferred when running gem5 SE mode."
