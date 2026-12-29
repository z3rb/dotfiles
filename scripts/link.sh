#!/usr/bin/env zsh
# link every stow package in shared/ into $HOME. safe to run again.
set -euo pipefail

REPO="${0:A:h:h}"
STOW_DIR="$REPO/shared"

if ! command -v stow &>/dev/null; then
  echo "stow not found (run: make brew)" >&2
  exit 1
fi

packages=("$STOW_DIR"/*(N/:t))
stamp="$(date +%Y%m%d%H%M%S)"

# stow refuses to overwrite real files, so move them aside first
for package in $packages; do
  for source in "$STOW_DIR/$package"/**/*(.DN); do
    [[ "$source:t" == .DS_Store ]] && continue
    target="$HOME/${source#$STOW_DIR/$package/}"

    # remove links left by the old layout ($REPO/zsh), which now point nowhere
    if [[ -L "$target" ]]; then
      dest="$(readlink "$target")"
      [[ "$dest" == /* ]] || dest="${target:h}/$dest"
      [[ "${dest:a}" == "$REPO/zsh/"* ]] && rm "$target"
    fi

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
