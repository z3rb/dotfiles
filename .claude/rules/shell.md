---
paths:
  - "**/*.sh"
  - "dot"
  - "**/*.zsh"
  - "**/.zshrc"
  - "**/.zprofile"
---

# shell

- scripts start with `#!/usr/bin/env zsh` and `set -euo pipefail`
- sourced files (`.zshrc`, `*.zsh`) must not use `set -e`; it would exit the shell
- scripts must be safe to run more than once
- quote expansions; use `$HOME` instead of a hardcoded home path
- guard optional tools with `command -v <tool>`, naming the tool actually used
