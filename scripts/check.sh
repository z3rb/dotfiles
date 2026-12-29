#!/usr/bin/env zsh
# read-only repo checks: shell syntax, shellcheck for bash, secret scan
set -euo pipefail

cd "${0:A:h:h}"

missing=()
for tool in shellcheck gitleaks; do
  command -v "$tool" &>/dev/null || missing+=("$tool")
done
if (( ${#missing} )); then
  echo "missing tools: ${missing[*]} (brew install ${missing[*]})" >&2
  exit 1
fi

failed=0

echo "> Checking shell files..."
# tracked files plus new ones that aren't ignored
for file in ${(0)"$(git ls-files -z --cached --others --exclude-standard)"}; do
  [[ -f "$file" ]] || continue
  first_line=""
  IFS= read -r first_line < "$file" || true

  case "$file:t" in
    *.zsh|.zshrc|.zprofile) zsh -n "$file" || failed=1 ;;
    *.sh|dot)
      if [[ "$first_line" == '#!'*zsh* ]]; then
        zsh -n "$file" || failed=1
      else
        { bash -n "$file" && shellcheck "$file" } || failed=1
      fi
      ;;
  esac
done

echo "> Scanning for secrets..."
gitleaks git . --redact --no-banner || failed=1
gitleaks dir . --redact --no-banner || failed=1

if (( failed )); then
  echo "> Checks failed" >&2
  exit 1
fi
echo "> All checks passed"
