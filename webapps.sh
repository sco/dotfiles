#!/usr/bin/env bash
# Web app launchers to add to and remove from a stock Omarchy install.
# Safe to re-run.
set -euo pipefail

ICONS="$(cd "$(dirname "$0")/webapps/icons" && pwd)"

# name|url. The icon is webapps/icons/<name>.png.
add=(
  "Tailscale|https://login.tailscale.com/admin/machines"
  "Muse|https://muse.ai"
  "Notes|https://notes.warthog-yo.ts.net"
  "Gmail|https://gmail.com"
  "Calendar|https://calendar.google.com"
)

# Preinstalled web apps I don't want. Names match their .desktop files in
# ~/.local/share/applications. Missing ones are skipped.
remove=(HEY Basecamp Discord)

for entry in "${add[@]}"; do
  IFS='|' read -r name url <<<"$entry"
  omarchy webapp install "$name" "$url" "$ICONS/$name.png"
done

for name in "${remove[@]}"; do
  OMARCHY_REMOVE_NOTIFY=false omarchy webapp remove "$name"
done
