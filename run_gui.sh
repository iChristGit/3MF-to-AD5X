#!/usr/bin/env bash
# Run the GUI straight from this folder, without installing anything.
cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" || exit 1
exec python3 bambu2ad5x_gui.py "$@"
