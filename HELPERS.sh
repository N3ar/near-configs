#!/bin/bash

notify() {
    local level="$1"
    local ts
    ts="$(date +%Y-%m-%dT%H:%M:%S%z)"

    case "$level" in
        "i" | "info")
            shift
            echo -e "${ts} [*] ${@}"
            ;;
        "w" | "warn")
            shift
            echo -e "${ts} \033[1;33m[!] WARN - ${@}\033[0m"
            ;;
        "e" | "error")
            shift
            echo -e "${ts} \033[1;31m[-] ERROR - ${@}\033[0m"
            ;;
        "s" | "success")
            shift
            echo -e "${ts} \033[0;32m[+] ${@}\033[0m"
            ;;
        *)
            notify i "${@}"
            ;;
    esac
}

update() {
    sudo apt -y update
}

upgrade() {
    sudo apt -y upgrade
}

get_script_dir()
{
    local SOURCE_PATH="${BASH_SOURCE[0]}"
    local SYMLINK_DIR
    local SCRIPT_DIR
    # Resolve symlinks recursively
    while [ -L "$SOURCE_PATH" ]; do
        # Get symlink directory
        SYMLINK_DIR="$( cd -P "$( dirname "$SOURCE_PATH" )" >/dev/null 2>&1 && pwd )"
        # Resolve symlink target (relative or absolute)
        SOURCE_PATH="$(readlink "$SOURCE_PATH")"
        # Check if candidate path is relative or absolute
        if [[ $SOURCE_PATH != /* ]]; then
            # Candidate path is relative, resolve to full path
            SOURCE_PATH=$SYMLINK_DIR/$SOURCE_PATH
        fi
    done
    # Get final script directory path from fully resolved source path
    SCRIPT_DIR="$(cd -P "$( dirname "$SOURCE_PATH" )" >/dev/null 2>&1 && pwd)"
    echo "$SCRIPT_DIR"
}

is_installed() {
    local binary="${1}"
    if command -v "${binary}" > /dev/null 2>&1; then
        notify i "${binary} is already installed"
        return 0
    fi
    notify i "${binary} is not installed"
    return 1
}

# TODO
#
#main() {
#    exit 0
#}
#
#if [ "${1}" != "--source-only" ]; then
#    main "${@}"
#fi
