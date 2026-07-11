#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
GEM5_DIR="${PROJECT_DIR}/tools/gem5"
GEM5_BIN="${GEM5_DIR}/build/X86/gem5.opt"
SE_FINDER="${PROJECT_DIR}/scripts/find_se_config.sh"

if [[ ! -e "${GEM5_DIR}/.git" ]]; then
    echo "gem5 repository not found at ${GEM5_DIR}" >&2
    echo "Run: cd ${PROJECT_DIR}/tools && git clone https://github.com/gem5/gem5.git" >&2
    exit 1
fi

if [[ ! -x "${GEM5_BIN}" ]]; then
    echo "gem5 binary not found at ${GEM5_BIN}" >&2
    echo "Run: cd ${GEM5_DIR} && scons build/X86/gem5.opt -j2" >&2
    exit 1
fi

if [[ ! -x "${SE_FINDER}" ]]; then
    echo "Missing helper script: ${SE_FINDER}" >&2
    exit 1
fi

SE_SCRIPT="$("${SE_FINDER}")"
"${GEM5_BIN}" --help >/dev/null

echo "gem5 checkout: ${GEM5_DIR}"
echo "gem5 binary:   ${GEM5_BIN}"
echo "SE config:     ${SE_SCRIPT}"
