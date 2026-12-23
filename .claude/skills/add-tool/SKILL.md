---
name: add-tool
description: add a Homebrew formula or cask to this repo, with any shell setup or config it needs. use when asked to add, install or track a tool.
---

1. confirm the exact name and type with `brew info <name>`
2. check its conflicts against the existing lists in `packages/`
3. add it to `packages/formulae.txt` or `packages/casks.txt`, keeping the list sorted
4. add shell setup only if the tool needs it, guarded by `command -v`
5. run `zsh -n` on any shell file changed
6. don't install it; say what to run
