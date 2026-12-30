# dotfiles
Mac setup: Homebrew packages, tool configs and macOS settings, linked with Stow.

## New Mac
```sh
xcode-select --install   # wait for it to finish
git clone https://github.com/z3rb/dotfiles ~/dotfiles
cd ~/dotfiles && ./dot setup work      # or: play
```

Then keep your name and email out of this public repo:

```sh
git config --file ~/.gitconfig.local user.name "Your Name"
git config --file ~/.gitconfig.local user.email "you@example.com"
```

## Daily commands
| Command | What it does |
|---|---|
| `dot update` | pull, install packages and relink |
| `dot brew [work\|play]` | install and upgrade packages |
| `dot link` | link configs into your home folder |
| `dot macos` | apply macOS settings |
| `dot check` | check scripts and scan for secrets |

## Commit hooks
`dot setup` and `dot update` turn on [pre-commit](https://pre-commit.com) for this repo. It scans for secrets, runs `dot check`, tidies whitespace, checks config files and commit messages, and blocks commits on `main`. Run everything by hand with `pre-commit run --all-files`.

## Layout
| Path | Contents |
|---|---|
| `home/<tool>/` | one Stow package per tool, mirroring your home folder |
| `brew/` | `Brewfile.shared`, `.work` and `.play` |
| `macos/defaults.sh` | macOS settings |
| `scripts/` | what `dot` runs |

## Adding a tool
1. add a `brew` or `cask` line to a file in `brew/`
2. put its config in `home/<tool>/`, at the path it has under your home folder
3. run `dot brew && dot link`

## Machine-specific settings
Use `~/.zshrc.local`, `~/.gitconfig.local` and `~/.claude/local.md`. None are tracked.

Existing files in the way of a link are renamed to `*.bak.<timestamp>`.
