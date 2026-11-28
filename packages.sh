#!/usr/bin/env bash
# Packages to add to and remove from a stock Omarchy install.
# All are in the Arch or Omarchy repos.
set -euo pipefail

omarchy pkg add \
  stow \
  1password \
  1password-cli \
  google-chrome \
  owe \
  socat \
  superwhisper-bin \
  tailscale \
  wtype

# Preinstalled packages I don't want. Safe to re-run: missing ones are skipped.
omarchy pkg drop \
  libreoffice-fresh
