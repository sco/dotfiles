#!/usr/bin/env bash
# Symlink each file under stow/<package>/ into $HOME with GNU Stow.
#
# --no-folding links individual files rather than whole directories, so files
# Omarchy creates in ~/.config/omarchy (locks, themes, plugins) stay out of the repo.
#
# A plain file already at a target path is moved aside to <file>.pre-dotfiles,
# or just deleted if it's identical to the repo copy.
set -euo pipefail

STOW_DIR="$(cd "$(dirname "$0")/stow" && pwd)"
cd "$STOW_DIR"

for pkg in */; do
  pkg="${pkg%/}"
  while IFS= read -r -d '' src; do
    rel="${src#"$pkg"/}"
    target="$HOME/$rel"
    if [[ -e $target && ! -L $target ]]; then
      if cmp -s "$src" "$target"; then
        rm "$target"
      else
        echo "    backing up $target -> $target.pre-dotfiles"
        mv "$target" "$target.pre-dotfiles"
      fi
    fi
  done < <(find "$pkg" \( -type f -o -type l \) -print0)
done

stow --no-folding --restow --target="$HOME" */
echo "    linked: $(ls -d */ | tr -d / | tr '\n' ' ')"
