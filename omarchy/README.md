# Omarchy

Config for Omarchy machines (currently `minibook`). This setup is separate from the
NixOS config for `mini` at the repo root and in `nix/`.

The only files tracked here are ones that differ from Omarchy's stock versions.
Everything else in `~/.config` stays as Omarchy installs it, so new defaults still
arrive with Omarchy updates.

## New machine

```sh
gh repo clone sco/dotfiles ~/dotfiles
~/dotfiles/omarchy/install.sh
```

`install.sh` installs packages and web apps, then runs `link.sh`.

## Layout

- `stow/<package>/` is laid out like `$HOME`. `link.sh` symlinks each file into place with GNU Stow.
  - `hypr` holds `input.lua` (natural scroll) and `monitors.lua` (rotated DSI-1 panel, specific to minibook).
  - `omarchy` holds `shell.json` (bar, dock, idle), `defaults/` (agent and dictation choices) and the `owe` theme-set hook.
  - `agents` holds `.agents/AGENTS.md`, notes shared by every coding agent. The Claude Code (`~/.claude/CLAUDE.md`), Codex and opencode paths are symlinks to it.
- `packages.sh` lists packages added on top of stock Omarchy.
- `webapps.sh` and `webapps/icons/` define custom web app launchers.

## Day to day

Edit files in `~/.config` as usual. The tracked ones are symlinks into this repo,
so `git status` in `~/dotfiles` shows your changes.

Some Omarchy commands, such as `omarchy bar …`, shell settings and `omarchy refresh`,
replace a file instead of editing it, which breaks its symlink. Run:

```sh
~/dotfiles/omarchy/sync.sh
```

It moves the new file back into the repo and re-links it. Then review `git diff`
and commit.

To start tracking another file, copy it to the same path under `stow/<package>/`
(create a new package directory if needed) and run `link.sh`.
