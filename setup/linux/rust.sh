#!/bin/sh

# Install Rust and tools

cargo_install(){
    if ! which "$1" > /dev/null 2> /dev/null
    then
        echo "============================================================"
        echo "Install $1" 
        echo "============================================================"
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

    cargo_install bat
    cargo_install eza
    cargo_install http httpie
    cargo_install rg ripgrep
fi

