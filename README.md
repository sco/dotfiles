# dotfiles

Overrides on top of a stock [Omarchy](https://omarchy.org) install.

The only files tracked here are ones that differ from Omarchy's defaults.
Everything else stays as Omarchy installs it, so new defaults still arrive with
Omarchy updates.

## Fresh install

After installing Omarchy:

```sh
git clone https://github.com/sco/dotfiles ~/dotfiles && ~/dotfiles/install.sh
```

The repo is public, so cloning doesn't need `gh auth`. You only need it to push.
`install.sh` is safe to re-run. It does four things:

1. `packages.sh` installs extra packages (including `stow`) and removes unwanted preinstalled ones.
2. `webapps.sh` adds web apps (Tailscale, Muse, Notes, Gmail, Calendar; icons in `webapps/icons/`) and removes unwanted preinstalled ones.
3. `link.sh` symlinks every file under `stow/<package>/` into `$HOME` with GNU Stow.
4. `settings.sh` applies settings that aren't files: the theme (White), default browser (Chrome), weather location (San Francisco) and git identity.

## What's tracked

`stow/<package>/` is laid out like `$HOME`:

- `hypr`: `input.lua` (natural scroll) and `monitors.lua` (minibook's rotated DSI-1 panel; other displays use Omarchy's defaults)
- `omarchy`: `shell.json` (bar, dock, idle), `defaults/` (default agent and dictation app) and `extensions/omarchy-menu.jsonc` (the Theme menu lists preferred themes: White and Vantablack)
- `bash`: `.bashrc`, which is Omarchy's stock file plus personal aliases
- `agents`: `.agents/AGENTS.md`, notes shared by every coding agent. `~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md` and `~/.config/opencode/AGENTS.md` are symlinks to it.

## Day to day

Edit files in `~/.config` as usual. The tracked ones are symlinks into this repo,
so `git status` in `~/dotfiles` shows your changes.

Some Omarchy commands, such as `omarchy bar …`, shell settings and `omarchy refresh`,
replace a file instead of editing it, which breaks its symlink. Afterwards, run:

```sh
~/dotfiles/sync.sh
```

It moves the new file back into the repo and re-links it. Then review `git diff`
and commit.

- **To track another file**, copy it to the same path under `stow/<package>/`
  (create a new package directory if needed) and run `./link.sh`.
- **For a setting changed with a command** (theme, font and so on), add the command to `settings.sh`.
