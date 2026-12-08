#!/usr/bin/env bash
# Settings that live outside ~/.config, or that tools rewrite in ways that would
# break a symlink, so they're applied with commands instead of tracked as files.
set -euo pipefail

# Theme (stock Omarchy starts on Tokyo Night). Only switch to White on a fresh
# install so existing machines keep whatever theme (including custom themes) they're using.
if [[ "$(omarchy theme current)" == "Tokyo Night" ]]; then
  omarchy theme set White
fi

# Default browser (stock Omarchy uses Chromium). Web apps open in it too.
omarchy default browser chrome

# Weather location (stock auto-detects it from your IP address). Stored in ~/.local/state, so it's set here.
omarchy weather location --set "San Francisco" 37.77,-122.42

# Git identity. `git config --global` writes to ~/.config/git/config by replacing
# the file, so it's set here instead of being a tracked file.
git config --global user.name "Scott Raymond"
git config --global user.email "sco@scottraymond.net"
