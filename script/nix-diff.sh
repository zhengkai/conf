#!/usr/bin/env bash

# 查看两个 nix build 之间的差异
#
# by codex

set -euo pipefail

profile="/nix/var/nix/profiles/system"

mapfile -t generations < <(
    nix-env --list-generations -p "$profile" |
        awk '$1 ~ /^[0-9]+$/ { print $1 }'
)

count="${#generations[@]}"

if [[ $# -eq 0 ]]; then
    if (( count < 2 )); then
        echo "Need at least two generations." >&2
        exit 1
    fi

    old="$profile-${generations[count - 2]}-link"
    new="$profile-${generations[count - 1]}-link"

elif [[ $# -eq 1 ]]; then
    if [[ ! "$1" =~ ^[0-9]+$ ]] || (( $1 < 1 )); then
        echo "Argument must be a positive integer." >&2
        exit 1
    fi

    n="$1"

    if (( n >= count )); then
        echo "Generation index out of range (1-$((count - 1)))." >&2
        exit 1
    fi

    old="$profile-${generations[n - 1]}-link"
    new="$profile-${generations[n]}-link"

elif [[ $# -eq 2 ]]; then
    if [[ "$1" =~ ^[0-9]+$ ]]; then
        old="$profile-$1-link"
    else
        old="$1"
    fi

    if [[ "$2" =~ ^[0-9]+$ ]]; then
        new="$profile-$2-link"
    else
        new="$2"
    fi

else
    echo "Usage: $0 [N | OLD_GENERATION NEW_GENERATION]" >&2
    exit 1
fi

if [[ ! -e "$old" ]]; then
    echo "Generation not found: $old" >&2
    exit 1
fi

if [[ ! -e "$new" ]]; then
    echo "Generation not found: $new" >&2
    exit 1
fi

old="$(readlink -f "$old")"
new="$(readlink -f "$new")"

echo "Comparing generations:"
echo "  OLD: $old"
echo "  NEW: $new"
echo

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

nix-store -qR "$old" | sort -u > "$tmp/old"
nix-store -qR "$new" | sort -u > "$tmp/new"

comm -13 "$tmp/old" "$tmp/new" > "$tmp/added"

if [[ ! -s "$tmp/added" ]]; then
    echo "No new store paths."
    exit 0
fi

mapfile -t paths < "$tmp/added"

limit="${LINES:-20}"
limit=$((limit - 10))
if (( limit < 12 )); then
    limit=10
fi

nix path-info -s "${paths[@]}" |
    sort -k2,2nr |
    awk -v limit="$limit" '
        BEGIN {
            printf "%12s  %s\n", "SIZE", "PACKAGE"
            printf "%12s  %s\n", "------------", "-------"
        }
        {
            bytes = $2
            total += bytes

            if (NR <= limit - 2) {
                cmd = "numfmt --to=iec-i --suffix=B " bytes
                cmd | getline size
                close(cmd)

                name = $1
                sub("^/nix/store/[a-z0-9]+-", "", name)

                printf "%12s  %s\n", size, name
            }
        }
        END {
            cmd = "numfmt --to=iec-i --suffix=B " total
            cmd | getline size
            close(cmd)

            printf "%12s  %s\n", size, "TOTAL"
        }
    '
