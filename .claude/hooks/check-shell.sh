#!/usr/bin/env bash
# syntax-check a shell file after claude edits it. exit 2 sends stderr to claude.
set -uo pipefail

command -v jq >/dev/null 2>&1 || exit 0
file=$(jq -r '.tool_input.file_path // empty')
[[ -f "$file" ]] || exit 0

case "$file" in
  *.zsh|*/.zshrc|*/.zprofile) shell=zsh ;;
  *.sh|*/dot)
    if [[ "$(head -n 1 "$file")" == *zsh* ]]; then shell=zsh; else shell=bash; fi ;;
  *) exit 0 ;;
esac

"$shell" -n "$file" || exit 2
