#!/usr/bin/env zsh
set -euo pipefail

# usage: brew.sh [work|play]. without an argument, uses the saved profile
REPO="${0:A:h:h}"
PROFILE_FILE="$HOME/.config/dotfiles/profile"

profile="${1:-}"
if [[ -z "$profile" && -f "$PROFILE_FILE" ]]; then
  profile="$(<"$PROFILE_FILE")"
fi
if [[ "$profile" != (work|play) ]]; then
  echo "usage: brew.sh work|play" >&2
  exit 1
fi

# Put an installed Homebrew on PATH (Apple Silicon, then Intel)
load_brew() {
  local brew_bin
  for brew_bin in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [[ -x "$brew_bin" ]]; then
      eval "$("$brew_bin" shellenv)"
      return 0
    fi
  done
}

# Ensure Homebrew
load_brew
if ! command -v brew &>/dev/null; then
  echo "> Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  load_brew
fi

mkdir -p "${PROFILE_FILE:h}"
echo "$profile" > "$PROFILE_FILE"

# take over apps that were already installed by hand instead of failing
export HOMEBREW_CASK_OPTS="${HOMEBREW_CASK_OPTS:---adopt}"

for name in shared "$profile"; do
  echo "> Installing $name packages..."
  brew bundle --file="$REPO/brew/Brewfile.$name"
done
