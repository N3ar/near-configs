#!/bin/bash

set -euo pipefail

source ./ENV.sh
source ./HELPERS.sh

TGT="llvm-ir-ls"
INSTALLER="${TGT}-install.sh"

notify "Installing LLVM IR Studio (Lang Server) via binary install"
pushd /tmp

notify "Downloading install script from GitHub repo"
URL="https://raw.githubusercontent.com/SohamTilekar/llvm-ir-studio/main/scripts/install.sh"
notify d "URL: ${URL}"
notify d "Install Script: $(pwd)/${INSTALLER}"
curl -fsSL "${URL}" -o "${INSTALLER}" || { notify e "Installer download failed"; exit 1; }

notify "Installing..."
bash ${INSTALLER} || { notify f "Installer failed returning: ${?}"; popd; exit 1; }

popd # tmp

notify s "Installation successful!"
notify "Install into Doom Emacs to use it in the editor"
exit 0
