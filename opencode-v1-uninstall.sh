#!/bin/bash 
set -euo pipefail

source ./ENV.sh
source ./HELPERS.sh

TGT=opencode
TGTLOC=${HOME}/.opencode/bin/${TGT}

notify "Uninstalling ${TGT}"
${TGT} uninstall || { notify f "Failed to uninstall ${TGT}"; exit 1; }

notify s "Uninstalled ${TGT}"
notify "Run the removal commands above to complete the process"

exit 0
