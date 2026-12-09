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

- `hypr`: `input.lua` (natural scroll) and `monitors.lua` (per-display rules for minibook's `DSI-1` and XPS's `LG Display 0x0804`, plus optional untracked `~/.config/hypr/monitors.local.lua`; other displays use Omarchy's defaults)
- `omarchy`: `shell.json` (bar, dock, idle) and `defaults/` (default agent and dictation app)
- `bash`: `.bashrc`, which is Omarchy's stock file plus personal aliases
- `starship`: `starship.toml`, Omarchy's stock prompt with a dimmed hostname prefix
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

## Common changes

### Monitors

Per-display rules live in `stow/hypr/.config/hypr/monitors.lua` (matched by output
or `desc:` from `hyprctl monitors all`), so the same file works across machines.
For one-off machine-specific overrides that shouldn't be shared, create an
untracked `~/.config/hypr/monitors.local.lua`; `monitors.lua` loads it if present.

### Web apps

Add a `"Name|url"` line to `webapps.sh` and save the icon as `webapps/icons/<Name>.png`.
Preinstalled web apps to remove go in the `remove` list in the same file.

### Packages

`packages.sh` has an `omarchy pkg add` list and an `omarchy pkg drop` list.

### Bar, clock and world clock

Use `omarchy bar set <widget> <key> <value>` (add `--json` for structured values),
then run `sync.sh`. For example, the clock format is
`omarchy bar set omarchy.clock format "'0'yyyyMMdd'T'HHmm"`.
The world clock's home city is its `here` setting, and it only applies while the
machine's time zone matches.
