#!/bin/sh

# Change shell to zsh
shellPath="$(which zsh)"
echo "============================================================"
echo "Change shell to [$shellPath]"
echo "============================================================"
chsh -s "$shellPath"

