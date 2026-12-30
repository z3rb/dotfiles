#!/usr/bin/env bash
# commit-msg hook: the first line must be a lowercase conventional commit
set -euo pipefail

subject=""
while IFS= read -r line || [[ -n "$line" ]]; do
  [[ -z "$line" || "$line" == '#'* ]] && continue
  subject="$line"
  break
done < "$1"

# messages git writes itself
case "$subject" in
  'Merge '* | 'Revert '* | 'fixup! '* | 'squash! '*) exit 0 ;;
esac

types='feat|fix|docs|style|refactor|perf|test|build|ci|chore|revert'
pattern="^($types)(\([a-z0-9._/-]+\))?!?: [^ ].*"
if [[ ! "$subject" =~ $pattern || "$subject" =~ [[:upper:]] ]]; then
  echo "not a lowercase conventional commit: $subject" >&2
  echo "example: fix: handle gz files in extract" >&2
  exit 1
fi
