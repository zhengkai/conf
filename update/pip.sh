#!/usr/bin/env bash

VENV="${HOME}/dev/venvs/default"

if ! "${VENV}/bin/python" -m pip --version &>/dev/null; then
    python -m venv "$VENV"
fi

if [ "$(which pip)" != "${VENV}/bin/pip" ]; then
	exit 1
fi

pip install --upgrade pip
pip install --upgrade yt-dlp
pip install --upgrade secretstorage
pip install --upgrade keyring
