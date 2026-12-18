#!/bin/bash 
set -euo pipefail

source ./ENV.sh
source ./HELPERS.sh

TGT=opencode
TGTLOC=${HOME}/.opencode/bin/${TGT}

# NOTE --no-modify-path doesn't update PATH variable
#      There should be a line in .nearrc after nvm init that adds it
INSTALLER="opencode-install.sh"
INSTALL_CMD="bash ${INSTALLER} --no-modify-path"

pushd /tmp
notify "Downloading installer to /tmp"
curl -fsSL https://opencode.ai/v2/install -o ${INSTALLER}

notify "Running installer"
${INSTALL_CMD}

# Test to see if it was installed correctly
if [[ ! -x ${TGTLOC} ]]; then
    notify f "Examine '/tmp/${INSTALLER}' for why"
    popd
    exit 1
fi

notify "Cleaning up"
rm opencode-install.sh
popd # Leave /tmp

notify s "${TGT} installed!"
