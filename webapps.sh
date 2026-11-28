#!/usr/bin/env bash
# Web app launchers to add to and remove from a stock Omarchy install.
# Icons for added apps live in webapps/icons.
set -euo pipefail

ICONS_SRC="$(cd "$(dirname "$0")/webapps/icons" && pwd)"
ICONS_DEST="$HOME/.local/share/applications/icons"

mkdir -p "$ICONS_DEST"
cp "$ICONS_SRC"/* "$ICONS_DEST/"

omarchy webapp install "Tailscale" "https://login.tailscale.com/admin/machines" "Tailscale.png"

# Preinstalled web apps I don't want. Names match their .desktop files in
# ~/.local/share/applications. Safe to re-run: missing ones are skipped.
for app in HEY Basecamp Discord; do
  OMARCHY_REMOVE_NOTIFY=false omarchy webapp remove "$app"
done
