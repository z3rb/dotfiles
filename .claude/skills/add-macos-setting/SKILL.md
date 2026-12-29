---
name: add-macos-setting
description: add or change a macOS defaults setting in macos/defaults.sh. use when asked to customize Finder, Dock, keyboard, screenshots or other system behavior.
---

1. read the current value with `defaults read <domain> <key>` when on a Mac
2. confirm the key still works on the current macOS release
3. add `defaults write` with an explicit type to the matching section of `macos/defaults.sh`
4. add a short comment saying what it does
5. give the command that undoes it (`defaults delete <domain> <key>`)
6. flag anything that weakens security and ask first
7. run `zsh -n macos/defaults.sh`; don't run the script
