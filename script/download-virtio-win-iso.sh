#! /usr/bin/env bash

FILE="/tmp/virtio-win.iso"

nix build nixpkgs#virtio-win.src --out-link "$FILE"

readlink "$FILE"
