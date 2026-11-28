#!/usr/bin/env bash
# Set up a fresh Omarchy install from this repo. Safe to re-run.
#
#   git clone https://github.com/sco/dotfiles ~/dotfiles && ~/dotfiles/install.sh
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

echo "==> Installing packages..."
bash "$DOTFILES/packages.sh"

echo "==> Installing web apps..."
bash "$DOTFILES/webapps.sh"

echo "==> Linking config..."
bash "$DOTFILES/link.sh"

echo "==> Applying settings..."
bash "$DOTFILES/settings.sh"

hyprctl reload >/dev/null 2>&1 || true
omarchy menu refresh >/dev/null 2>&1 || true  # pick up the linked menu extension
echo "Done. Open a new terminal to pick up shell changes."
