#!/usr/bin/env zsh
# link every stow package in home/ into $HOME. safe to run again.
set -euo pipefail

REPO="${0:A:h:h}"
STOW_DIR="$REPO/home"

if ! command -v stow &>/dev/null; then
  echo "stow not found (run: make brew)" >&2
  exit 1
fi

packages=("$STOW_DIR"/*(N/:t))
stamp="$(date +%Y%m%d%H%M%S)"

# remove links left by earlier layouts, including whole folders such as
# ~/.config/bat. only links into this repo but outside home/ are touched
old_paths=(zsh shared .gitconfig .wezterm.lua .config/bat .config/starship.toml)
for link in "$HOME"/*(ND@) "$HOME"/.config/**/*(ND@); do
  dest="$(readlink "$link")"
  [[ "$dest" == /* ]] || dest="${link:h}/$dest"
  dest="${dest:a}"
  dest="${dest:h:A}/${dest:t}"
  [[ "$dest" == "$REPO"/* && "$dest" != "$STOW_DIR"/* ]] || continue

  rel="${dest#$REPO/}"
  # keep links to other files in the repo that still exist
  if [[ -e "$link" ]] && ! (( ${old_paths[(I)${rel}]} )) && [[ "$rel" != (zsh|shared)/* ]]; then
    continue
  fi
  rm "$link"
  echo "> Removed old link $link"
done

# stow refuses to overwrite real files, so move them aside first
for package in $packages; do
  for source in "$STOW_DIR/$package"/**/*(.DN); do
    [[ "$source:t" == .DS_Store ]] && continue
    target="$HOME/${source#$STOW_DIR/$package/}"

    [[ -f "$target" && ! -L "$target" && "${target:A}" != "${source:A}" ]] || continue
    mv "$target" "$target.bak.$stamp"
    echo "> Backed up $target to $target.bak.$stamp"
  done
done

stow --dir="$STOW_DIR" --target="$HOME" --no-folding --ignore='\.DS_Store' \
  --restow $packages
echo "> Linked: $packages"

# bat and delta load the catppuccin syntax theme from this cache
if command -v bat &>/dev/null; then
  bat cache --build >/dev/null
fi
