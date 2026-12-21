#!/usr/bin/env bash

if [ -z "$DISPLAY" ]; then
	exit
fi

gsettings set org.gnome.desktop.interface enable-animations false

cd "$(dirname "$(readlink -f "$0")")" || exit 1
readarray -t list < list-desktop

sudo DEBIAN_FRONTEND=noninteractive apt-get update
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y "${list[@]}"
