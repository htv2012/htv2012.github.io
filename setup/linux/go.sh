#!/bin/sh

echo "============================================================"
echo "Install Go"
echo "============================================================"

# Download the latest
wget --directory-prefix=/tmp https://go.dev/dl/go1.27.4.linux-amd64.tar.gz

if [ -d /usr/local/go ]
then
    echo Found existing Golang
    sudo rm -fr /usr/local/go
fi

sudo tar -C /usr/local -xzf /tmp/go1.27.4.linux-amd64.tar.gz

