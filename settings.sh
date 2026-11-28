#!/usr/bin/env bash
# Settings that live outside ~/.config, or that tools rewrite in ways that would
# break a symlink, so they're applied with commands instead of tracked as files.
set -euo pipefail

# Theme (stock Omarchy starts on Tokyo Night). Only re-apply it if it's different,
# since a theme change restarts parts of the desktop.
if [[ "$(omarchy theme current)" != "White" ]]; then
  omarchy theme set White
fi

# Default browser (stock Omarchy uses Chromium). Web apps open in it too.
omarchy default browser chrome

# Git identity. `git config --global` writes to ~/.config/git/config by replacing
# the file, so it's set here instead of being a tracked file.
git config --global user.name "Scott Raymond"
git config --global user.email "sco@scottraymond.net"
