#!/bin/bash

set -eou pipefail

source ./HELPERS.sh
source ./ENV.sh

PATCH=${SCRIPT_DIR}/dotfiles/zshrc.patch

notify i installing zshrc.patch and near-dotfiles

# TODO Check for patch canary. Exit if found.


# Append zshrc.patch into shell rc file
case $SHELL in
    *zsh)
        TGT="${HOME}/.zshrc"
        notify i "installing into ${TGT}"
        cat "${PATCH}" >> "${TGT}"
        ;;
    *bash)
        TGT="${HOME}/.bashrc"
        notify i "installing into ${TGT}"
        cat "${PATCH}" >> "${TGT}"
        ;;
    *)
        notify e "$SHELL is not supported"
        exit 1
        ;;
esac

notify s "$SHELL profile patched!"
exit 0
