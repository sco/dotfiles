#!/usr/bin/env bash
# Set up an Omarchy machine from this repo: packages, web apps, then config links.
# Safe to re-run.
set -euo pipefail

OMARCHY="$(cd "$(dirname "$0")" && pwd)"

echo "==> Installing packages..."
bash "$OMARCHY/packages.sh"

echo "==> Installing web apps..."
bash "$OMARCHY/webapps.sh"

echo "==> Linking config..."
bash "$OMARCHY/link.sh"

echo "Done. Run 'hyprctl reload' (or log out and back in) to pick up Hyprland changes."
