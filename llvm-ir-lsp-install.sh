#!/bin/bash

set -euo pipefail

source ./ENV.sh
source ./HELPERS.sh

notify "Doing LLVM IR Studio (Lang Server) binary install"
pushd /tmp
curl -fsSL https://raw.githubusercontent.com/SohamTilekar/llvm-ir-studio/main/install.sh | bash
ERRNUM=$?
popd # tmp

if [[ $ERRNUM -ne 0 ]]; then
    notify f "Installation failed returning: ${ERRNUM}"
    exit ${ERRNUM}
fi

notify s "Installation successful!"
notify "Install into Doom Emacs to use it in the editor"
exit 0
