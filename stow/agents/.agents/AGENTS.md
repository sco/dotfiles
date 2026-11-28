# Notes for agents

Shared instructions for every coding agent on this machine. This file is the
source; ~/.claude/CLAUDE.md, ~/.codex/AGENTS.md and ~/.config/opencode/AGENTS.md
are symlinks to it. It lives in the public repo sco/dotfiles at
stow/agents/.agents/AGENTS.md, so never put secrets here.

## Dotfiles

- Overrides on top of stock Omarchy are tracked in `~/dotfiles` (GitHub:
  `sco/dotfiles`, public). See `~/dotfiles/README.md`.
- Tracked files in `~/.config` (and `~/.bashrc`) are GNU Stow symlinks into
  `~/dotfiles/stow/<package>/`. To track a newly customized file, copy it to the
  same path under `stow/<package>/` and run `~/dotfiles/link.sh`.
- Settings changed with a command rather than a file (theme, git identity)
  belong in `~/dotfiles/settings.sh`.
- Some Omarchy commands (`omarchy bar …`, shell settings, `omarchy refresh`)
  replace a file instead of editing it, which breaks its symlink. After those,
  run `~/dotfiles/sync.sh` and review `git diff` in `~/dotfiles`.
- The repo is public: check for secrets, and ask before pushing.
