#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
HELLO_DIR="${PROJECT_DIR}/experiments/hello_gem5"
HELLO_STATIC="${HELLO_DIR}/hello_static"
HELLO_DYNAMIC="${HELLO_DIR}/hello"

require_static=0

if [[ "${1:-}" == "--require-static" ]]; then
    require_static=1
fi

if [[ -x "${HELLO_STATIC}" ]]; then
    echo "${HELLO_STATIC}"
    exit 0
fi

if [[ -x "${HELLO_DYNAMIC}" ]]; then
    if [[ "${require_static}" -eq 1 ]]; then
        echo "Only dynamic hello binary found: ${HELLO_DYNAMIC}" >&2
        echo "gem5 SE usually needs a static guest binary. Rebuild after static linking works." >&2
        exit 1
    fi

    echo "${HELLO_DYNAMIC}"
    exit 0
fi

echo "No built hello binary found under ${HELLO_DIR}" >&2
echo "Run: ${PROJECT_DIR}/scripts/build_hello.sh" >&2
exit 1
