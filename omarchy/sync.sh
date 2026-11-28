#!/usr/bin/env bash
# Pull back changes Omarchy made to tracked files, then re-link.
#
# Some Omarchy commands save atomically (write a temp file, then mv over the old
# one). omarchy-shell-config does this for shell.json, so any bar or shell
# setting change replaces the symlink with a plain file. `stow --adopt` moves
# those files back into the repo and re-creates the links. Afterwards
# `git diff` shows exactly what changed.
set -euo pipefail

OMARCHY="$(cd "$(dirname "$0")" && pwd)"
cd "$OMARCHY/stow"

stow --no-folding --adopt --restow --target="$HOME" */

cd "$OMARCHY/.."
git status --short -- omarchy/stow
