#!/usr/bin/env bash
# Packages on top of a stock Omarchy install. All are in the Arch or Omarchy repos.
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
