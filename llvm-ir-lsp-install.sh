#!/bin/bash

set -euo pipefail

source ./ENV.sh
source ./HELPERS.sh

TGT="llvm-ir-ls"
REF="main"
INSTALL_DIR="${HOME}/.local/bin"

WORK_DIR="$(mktemp -d)"; trap 'rm -rf "${WORK_DIR}"' EXIT
INSTALLER="${WORK_DIR}/${TGT}-install.sh"

notify "Installing LLVM IR Studio (Lang Server) via binary install"
notify "Downloading install script from GitHub repo"
URL="https://raw.githubusercontent.com/SohamTilekar/llvm-ir-studio/${REF}/scripts/install.sh"
curl -fsSL "${URL}" -o "${INSTALLER}" || { notify e "Installer download failed"; exit 1; }

notify "Installing..."
bash "${INSTALLER}" || { rc=$?; notify f "Installer failed returning: ${rc}"; exit "${rc}"; }

[[ -x "${INSTALL_DIR}/${TGT}" ]] || { notify e "Missing ${INSTALL_DIR}/${TGT}"; exit 1; }

notify s "Installation successful! $(command -v "${TGT}" || echo "${INSTALL_DIR}/${TGT}")"
notify "Install into Doom Emacs to use it in the editor"

exit 0
