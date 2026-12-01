#!/bin/sh
# Install Rust and tools

install_if_not_found(){
    if ! which "$1" > /dev/null 2> /dev/null
    then
        echo cargo install "${2:-$1}"
    fi
}

if ! which rustc > /dev/null 2> /dev/null
then
    echo "============================================================"
    echo "Install rust"
    echo "============================================================"
    
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
    PATH=$HOME/.cargo/bin:$PATH

    install_if_not_found bat
    install_if_not_found eza
    install_if_not_found http httpie
    install_if_not_found rg ripgrep
fi

