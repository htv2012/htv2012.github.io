#!/usr/bin/env bash

echo "============================================================"
echo "Install Go"
echo "============================================================"

if [ -z "$1" ]
then
    echo "Please supply the path to the Golang installer "
    echo "The download instruction is at https://go.dev/doc/install"
    exit
fi

if [ -d /usr/local/go ]
then
    echo Found existing Golang
    sudo rm -fr /usr/local/go
fi

sudo tar -C /usr/local -xzf "$1"

