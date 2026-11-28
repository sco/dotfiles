#!/usr/bin/env bash
# Custom web app launchers. Icons live in webapps/icons.
set -euo pipefail

ICONS_SRC="$(cd "$(dirname "$0")/webapps/icons" && pwd)"
ICONS_DEST="$HOME/.local/share/applications/icons"

mkdir -p "$ICONS_DEST"
cp "$ICONS_SRC"/* "$ICONS_DEST/"

omarchy webapp install "Tailscale" "https://login.tailscale.com/admin/machines" "Tailscale.png"
