#!/bin/sh

echo "============================================================"
echo "Install uv"
echo "============================================================"

tool_install() {
    if ! which "$1" > /dev/null 2> /dev/null
    then
        uv tool install "$1"
    fi
}

if ! which uv > /dev/null 2> /dev/null
then
    curl -LsSf https://astral.sh/uv/install.sh | sh
    PATH=$HOME/.local/bin:$PATH
    tool_install  copier
fi

