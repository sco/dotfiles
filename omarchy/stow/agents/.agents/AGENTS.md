# Notes for agents

Shared instructions for every coding agent on this machine. This file is the
source; ~/.claude/CLAUDE.md, ~/.codex/AGENTS.md and ~/.config/opencode/AGENTS.md
are symlinks to it. It lives in the public repo sco/dotfiles at
omarchy/stow/agents/.agents/AGENTS.md, so never put secrets here.

## Dotfiles (Omarchy machines, e.g. minibook)

- Configs that differ from stock Omarchy are tracked in `~/dotfiles` (GitHub:
  `sco/dotfiles`, public) as GNU Stow packages under `omarchy/stow/<package>/`.
  The files in `~/.config` are symlinks into the repo. See `~/dotfiles/omarchy/README.md`.
- To track a newly customized file, copy it to the same path under
  `omarchy/stow/<package>/` and run `~/dotfiles/omarchy/link.sh`.
- Some Omarchy commands (`omarchy bar …`, shell settings, `omarchy refresh`)
  replace a file instead of editing it, which breaks its symlink. After those,
  run `~/dotfiles/omarchy/sync.sh` and review `git diff` in `~/dotfiles`.
- The repo root `.config/hypr` and `nix/` belong to `mini` (NixOS, bare-repo
  checkout at `~/.dotfiles`). Don't mix them with the Omarchy setup.
- The repo is public: check for secrets, and ask before pushing.
