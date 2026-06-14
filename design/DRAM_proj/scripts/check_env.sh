#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"

required_cmds=(
    git
    python3
    gcc
    g++
    make
    scons
    protoc
)

missing=0

check_cmd() {
    local cmd="$1"

    if command -v "${cmd}" >/dev/null 2>&1; then
        printf "OK      %s -> %s\n" "${cmd}" "$(command -v "${cmd}")"
    else
        printf "MISSING %s\n" "${cmd}"
        missing=1
    fi
}

check_git_https() {
    local git_exec_path
    local git_https_helper

    if ! command -v git >/dev/null 2>&1; then
        return
    fi

    git_exec_path="$(git --exec-path 2>/dev/null || true)"
    git_https_helper="${git_exec_path}/git-remote-https"

    if [[ -n "${git_exec_path}" && -x "${git_https_helper}" ]]; then
        printf "OK      git-https -> %s\n" "${git_https_helper}"
    else
        echo "BROKEN  git HTTPS transport (git clone https://... will fail)"
        missing=1
    fi
}

for cmd in "${required_cmds[@]}"; do
    check_cmd "${cmd}"
done

check_git_https

if [[ "${missing}" -ne 0 ]]; then
    cat <<EOF

Some required host tools are missing.
Install them on Ubuntu with:

sudo apt update
sudo apt install -y build-essential git m4 scons zlib1g zlib1g-dev \
libprotobuf-dev protobuf-compiler libprotoc-dev libgoogle-perftools-dev \
python3-dev python3-pip

If git clone over HTTPS fails with:
git: 'remote-https' is not a git command

the active git installation is incomplete. Reinstall git from Ubuntu apt
and rerun this check.

Checked project:
${PROJECT_DIR}
EOF
    exit 1
fi

echo
echo "Host environment looks ready for gem5 build and run."
