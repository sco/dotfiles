# dotfiles

Personal config for `sco` machines.

## Current NixOS Setup

This machine is `mini`.

The active NixOS/Home Manager config lives in:

```sh
~/nix
```

Use this to apply changes:

```sh
nrs
```

`nrs` is a Home Manager helper for:

```sh
sudo nixos-rebuild switch --flake path:/home/sco/nix#mini
```

`/etc/nixos` is old/bootstrap config, not the source of truth.

## Layout

- `nix/` - NixOS and Home Manager config
- `.config/hypr/` - Hyprland config and local keybindings
- `.config/quickshell/` - Quickshell config
- `bin/` - personal scripts
- `.shell.common` - portable shell additions sourced by Home Manager

## Omarchy

`omarchy/` holds the config for Omarchy machines (currently `minibook`): Stow packages plus install scripts. See `omarchy/README.md`. It is separate from the NixOS setup for `mini`.
