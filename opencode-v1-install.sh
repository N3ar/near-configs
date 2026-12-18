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
curl -fsSL https://opencode.ai/install -o ${INSTALLER}
less -s ${INSTALLER}

${INSTALL_CMD}

# Test to see if it was installed correctly
if [[ ! -x ${TGTLOC} ]]; then
    notify e "INSTALLATION FAILED"
    notify e "Examine '/tmp/${INSTALLER}' for why"
    popd
    exit 1
fi

rm opencode-install.sh
popd # Leave /tmp
