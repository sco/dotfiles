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

## Common changes

### Preferred themes

The Theme menu (Super+Ctrl+T, or Appearance → Theme) lists only preferred themes,
plus "All themes…" for Omarchy's full picker. The list is in
`stow/omarchy/.config/omarchy/extensions/omarchy-menu.jsonc`. To add a theme, copy
one of the `appearance.theme.<name>` lines and change the id, label and both theme
names. `omarchy theme list` shows the exact names.

Stock themes can't be removed: they belong to the `omarchy` package and come back
on update. `omarchy theme remove` only deletes themes installed with
`omarchy theme install`. That's why this overrides the menu instead.

Two quirks of menu overrides:

- **Fields you leave out come through blank, not inherited.** An override of an
  existing entry must restate its `icon`, `label` and `aliases`. Otherwise the menu
  shows the raw id as the title, and routes like `omarchy menu summon theme` stop
  resolving.
- **The menu doesn't notice a newly linked file.** Run `omarchy menu refresh`.
  (`install.sh` does this. Edits to an already-linked file reload on their own.)

The theme applied on a fresh install is set separately, in `settings.sh`.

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
