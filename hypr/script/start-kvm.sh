#! /usr/bin/env bash

VM_NAME="win11"

hyprctl dispatch 'hl.dsp.focus({ workspace = "name:win11" })'

LOCK_FILE="${HOME}/dev/hypr/$(basename "$0")-${VM_NAME}.lock"
exec 200>"$LOCK_FILE"
flock -n 200 || exit

set -x
if ! virsh -c qemu:///system list --state-running --name | grep -Fxq "$VM_NAME"; then
	notify-send -t 1000 "virsh starting $VM_NAME"
	sudo virsh start "$VM_NAME" &
fi

if [ "$(hyprctl activeworkspace -j | jq '.windows')" -eq 0 ]; then
	hyprctl dispatch "hl.dsp.exec_cmd('virt-manager --connect qemu:///system --show-domain-console $VM_NAME', {
	    workspace = 'name:${VM_NAME}',
	    fullscreen = true,
	})"
fi

sleep 3

# if ! virsh list --state-running --name | grep -q "^${VM_NAME}$"; then
# 	sudo virsh start "${VM_NAME}" &>/dev/null || :
# fi
