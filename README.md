# dotfiles
Stores configuration files for visual and functional enhancements.

## New Mac
```sh
xcode-select --install   # wait for it to finish
git clone https://github.com/z3rb/dotfiles ~/dotfiles
cd ~/dotfiles && ./bootstrap.sh
```

Existing config files in the way are renamed to `*.bak.<timestamp>`. Put your
git name, email and other machine-specific settings in `~/.gitconfig.local`.

## Commands
| Command | What it does |
|---|---|
| `make` | everything `bootstrap.sh` does |
| `make brew` | install and upgrade packages |
| `make link` | link configs into your home folder |
| `make macos` | apply macOS settings |
| `make check` | check scripts and scan for secrets |

## Upgrading from the old layout
If you linked `zsh` before this layout, unlink it **before** pulling:

```sh
cd ~/dotfiles && stow -D zsh && git pull && make link
```
