#!/usr/bin/env bash

WORKSPACE="chrome-default"
PROFILE="Profile 1"

current=$(hyprctl activeworkspace -j | jq -r '.name | sub("^name:"; "")')

if [[ "$current" == "$WORKSPACE" ]]; then
    hyprctl dispatch 'hl.dsp.focus({ workspace = "previous" })'
    exit
fi

if ! hyprctl dispatch "hl.dsp.focus({ workspace = \"name:${WORKSPACE}\" })"; then
    exit 1
fi

has=$(hyprctl clients -j | jq --arg ws "$WORKSPACE" '
    [
        .[]
        | select((.workspace.name | sub("^name:"; "")) == $ws)
    ]
    | length
')

if [[ "$has" -gt 0 ]]; then
    exit
fi

google-chrome --profile-directory="$PROFILE"
