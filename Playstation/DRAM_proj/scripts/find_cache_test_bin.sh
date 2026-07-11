#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
CACHE_DIR="${PROJECT_DIR}/experiments/simple_cache_test"
CACHE_STATIC="${CACHE_DIR}/cache_test_static"
CACHE_DYNAMIC="${CACHE_DIR}/cache_test"

if [[ -x "${CACHE_STATIC}" ]]; then
    echo "${CACHE_STATIC}"
    exit 0
fi

if [[ -x "${CACHE_DYNAMIC}" ]]; then
    echo "${CACHE_DYNAMIC}"
    exit 0
fi

echo "No built cache-test binary found under ${CACHE_DIR}" >&2
echo "Run: ${PROJECT_DIR}/scripts/build_cache_test.sh" >&2
exit 1
