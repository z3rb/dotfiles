#!/usr/bin/env zsh
# set up a mac: command line tools, homebrew, config links, macos settings
set -euo pipefail

REPO="${0:A:h}"
PROFILE="${1:-}"

if [[ -z "$PROFILE" && -f "$HOME/.config/dotfiles/profile" ]]; then
  PROFILE="$(<"$HOME/.config/dotfiles/profile")"
fi
if [[ "$PROFILE" != (work|play) ]]; then
  echo "usage: ./bootstrap.sh work|play" >&2
  exit 1
fi

if ! xcode-select -p &>/dev/null; then
  echo "> Installing Command Line Tools (finish the dialog to continue)..."
  xcode-select --install
  until xcode-select -p &>/dev/null; do sleep 10; done
fi

"$REPO/scripts/brew.sh" "$PROFILE"

# brew.sh ran in its own shell, so put homebrew on PATH here for stow
for brew_bin in /opt/homebrew/bin/brew /usr/local/bin/brew; do
  if [[ -x "$brew_bin" ]]; then
    eval "$("$brew_bin" shellenv)"
    break
  fi
done

"$REPO/scripts/link.sh"
"$REPO/scripts/macos.sh"

echo "> Done. Open a new terminal."
