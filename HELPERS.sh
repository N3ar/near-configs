#!/bin/bash

# TODO Setup logging that emits these notifications as log messages into the system
# TODO Use a set log level in ENV.sh or set on invocation to assert a log level for notifications
# TODO Control all other output with progress or updates to de-clutter terminal
notify() {
    # TODO Ensure these logs are syslog parsable
    local level="$1"
    local ts
    ts="$(date +%Y-%m-%dT%H:%M:%S%z)"

    case "$level" in
        "d" | "debug") # TODO Make grey
            shift
            echo -e "${ts} [\'] ${@}"
            ;;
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
            echo -e "${ts} \033[1;31m[X] ERROR - ${@}\033[0m"
            ;;
        "s" | "success")
            shift
            echo -e "${ts} \033[0;32m[+] ${@}\033[0m"
            ;;
        "f" | "fail")
            shift
            echo -e "${ts} \033[1;31m[-] ${@}\033[0m"
            ;;
        *)
            notify i "${@}"
            ;;
    esac
}

# TODO change update to call full-update
# TODO Add tracking to .nearrc that receives a value updated by calls to full-update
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
    notify i "$SCRIPT_DIR"
}

is_installed() {
    local binary="${1}"
    if command -v "${binary}" > /dev/null 2>&1; then
        notify i "${binary} is already installed"
        return 0
    fi
    notify w "${binary} is not installed"
    return 1
}
