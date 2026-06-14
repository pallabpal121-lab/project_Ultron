# ========================================================================
# Project Environment Setup Script (set_proj)
# ========================================================================

# Get current script directory
if [ -n "$BASH_VERSION" ]; then
    PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
elif [ -n "$ZSH_VERSION" ]; then
    PROJECT_DIR="$(cd "$(dirname "${%):-%x}")" && pwd)"
else
    PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
fi

export PROJECT_DIR
export CONTAINER_NAME="iic-osic-tools_xvnc_uid_$(id -u)"

# Colors for output
if [ -t 1 ]; then
    COLOR_TITLE="\e[1;36m"
    COLOR_INFO="\e[1;32m"
    COLOR_WARN="\e[1;33m"
    COLOR_RESET="\e[0m"
else
    COLOR_TITLE=""
    COLOR_INFO=""
    COLOR_WARN=""
    COLOR_RESET=""
fi

echo -e "${COLOR_TITLE}"
echo "   ___       _   _                 _ _         "
echo "  / _ \ _ __| |_(_) __ _ _ __ __ _| (_)___  ___"
echo " / /_\ \ '__| __| |/ _\` | '__/ _\` | | / __|/ _ \\"
echo "/ /_\\\ \ |  | |_| | (_| | | | (_| | | \__ \  __/"
echo "\____/_\_|   \__|_|\__, |_|  \__,_|_|_|___/\___|"
echo "                   |___/                        "
echo -e "${COLOR_RESET}"
echo -e "${COLOR_INFO}[INFO] Setting up project environment in: ${PROJECT_DIR}${COLOR_RESET}"

# Check docker status
if ! command -v docker &> /dev/null; then
    echo -e "${COLOR_WARN}[WARNING] Docker command not found. Please install Docker to use the EDA tools.${COLOR_RESET}"
else
    if ! docker ps --format '{{.Names}}' | grep -qx "$CONTAINER_NAME"; then
        echo -e "${COLOR_INFO}[INFO] Starting Docker container '$CONTAINER_NAME'...${COLOR_RESET}"
        docker start "$CONTAINER_NAME" >/dev/null 2>&1 || echo -e "${COLOR_WARN}[WARNING] Could not start container automatically.${COLOR_RESET}"
    fi
fi

# Define wrapper executor
run_in_container() {
    local host_cwd="$PWD"
    local container_cwd=""
    local host_eda_root="/home/pallab-pal/eda"
    local host_design_root="$host_eda_root/design"
    local candidates=()

    if [[ "$host_cwd" == "$host_design_root"* ]]; then
        candidates+=("/foss/designs${host_cwd#$host_design_root}")
    fi
    if [[ "$host_cwd" == "$host_eda_root"* ]]; then
        candidates+=("/foss/designs${host_cwd#$host_eda_root}")
    fi

    # Ensure container is running
    if ! docker ps --format '{{.Names}}' | grep -qx "$CONTAINER_NAME"; then
        echo -e "${COLOR_INFO}[INFO] Container '$CONTAINER_NAME' is not running. Starting it...${COLOR_RESET}" >&2
        docker start "$CONTAINER_NAME" >/dev/null
    fi

    for candidate in "${candidates[@]}"; do
        if docker exec -i "$CONTAINER_NAME" bash -lc '[ -d "$1" ] && [ -f "$1/rtl/design/asic_256.v" ]' -- "$candidate" >/dev/null 2>&1; then
            container_cwd="$candidate"
            break
        fi
    done

    if [[ -z "$container_cwd" ]]; then
        echo -e "${COLOR_WARN}[ERROR] Could not resolve container project path.${COLOR_RESET}" >&2
        printf '%s\n' "${candidates[@]}" >&2
        return 1
    fi

    local cmd="$1"
    shift
    
    # Translate absolute paths under the current project root into the
    # resolved container project root. Most flow arguments are relative,
    # so this is only needed for occasional absolute-path invocations.
    local translated_args=()
    for arg in "$@"; do
        if [ -e "$arg" ]; then
            local abs_path
            abs_path=$(realpath "$arg" 2>/dev/null || echo "$arg")
            if [[ "$abs_path" == "$host_cwd"* ]]; then
                translated_args+=("${container_cwd}${abs_path#$host_cwd}")
                continue
            fi
        elif [[ "$arg" == "$host_cwd"* ]]; then
            translated_args+=("${container_cwd}${arg#$host_cwd}")
            continue
        fi
        translated_args+=("$arg")
    done

    local tty_flag=""
    if [ -t 0 ] && [ -t 1 ]; then
        tty_flag="-t"
    fi

    docker exec -i $tty_flag -w "$container_cwd" "$CONTAINER_NAME" bash -lc "$cmd \"\${@}\"" -- "${translated_args[@]}"
}

# Export wrappers for EDA tools
iverilog() { run_in_container iverilog "$@"; }
vvp() { run_in_container vvp "$@"; }
verilator() { run_in_container verilator "$@"; }
slang() { run_in_container slang "$@"; }
verible-verilog-lint() { run_in_container verible-verilog-lint "$@"; }
surelog() { run_in_container surelog "$@"; }
yosys() { run_in_container yosys "$@"; }
sby() { run_in_container sby "$@"; }
sta() { run_in_container sta "$@"; }
librelane() { run_in_container librelane "$@"; }
sak-vlint() { run_in_container sak-vlint.sh "$@"; }
sak-pdk-script() { run_in_container sak-pdk-script.sh "$@"; }

export -f run_in_container
export -f iverilog
export -f vvp
export -f verilator
export -f slang
export -f verible-verilog-lint
export -f surelog
export -f yosys
export -f sby
export -f sta
export -f librelane
export -f sak-vlint
export -f sak-pdk-script

echo -e "${COLOR_INFO}[INFO] Sourced EDA tools wrapper commands: iverilog, vvp, verilator, slang, verible-verilog-lint, surelog, yosys, sby, sta, librelane, sak-vlint, sak-pdk-script${COLOR_RESET}"
echo -e "${COLOR_INFO}[INFO] You can now run 'make lint' or run individual tools directly (e.g. 'verilator asic.v').${COLOR_RESET}"

# Bash completion for make command to autocomplete Verilog files after lint targets
_custom_make_completion() {
    local cur="${COMP_WORDS[COMP_CWORD]}"
    
    # Check if any target starts with "lint" or "synth"
    local is_file_arg=0
    local word
    for word in "${COMP_WORDS[@]}"; do
        if [[ "$word" == lint* || "$word" == synth* || "$word" == sta* || "$word" == layout* || "$word" == view* || "$word" == see* ]]; then
            is_file_arg=1
            break
        fi
    done
    
    if [ $is_file_arg -eq 1 ]; then
        # Suggest all files and directories in current folder
        COMPREPLY=( $(compgen -f -- "$cur") )
        return 0
    fi
    
    # Fallback to standard make completion if available
    if declare -F _make >/dev/null; then
        _make
    else
        local targets
        targets=$(make -qp 2>/dev/null | grep -E '^[a-zA-Z0-9_.-]+:([^=]|$)' | cut -d: -f1 | sort -u)
        COMPREPLY=( $(compgen -W "$targets" -- "$cur") )
    fi
}
complete -F _custom_make_completion make
