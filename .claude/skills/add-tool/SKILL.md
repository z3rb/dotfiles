---
name: add-tool
description: add a Homebrew formula or cask to this repo, with any shell setup or config it needs. use when asked to add, install or track a tool.
---

1. confirm the exact name and type with `brew info <name>`
2. check its conflicts against the Brewfiles in `brew/`
3. ask whether it is shared, work or play, then add a `brew` or `cask` line to `brew/Brewfile.<group>`, keeping it sorted
4. add shell setup only if the tool needs it, guarded by `command -v`
5. run `zsh -n` on any shell file changed
6. don't install it; say what to run
