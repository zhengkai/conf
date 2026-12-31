#!/usr/bin/env bash

if [ -z "$1" ] || [ ! -d "$1" ]; then
    >&2 echo "input a path for git pull"
    exit 1
fi

cd "$1" || exit 1

if ! git status --porcelain >/dev/null 2>&1; then
    exit 1
fi

if [ -n "$(git status --porcelain)" ]; then
    exit
fi

BRANCH=$(git branch --show-current)
if [ -z "$BRANCH" ]; then
    exit
fi

git fetch || exit 1

if git merge-base --is-ancestor HEAD "origin/${BRANCH}"; then
    git pull --ff-only || exit 1
    git submodule update --init --recursive || exit 1
fi

git gc --auto
