# dotfiles
Stores configuration files for visual and functional enhancements.

## New Mac
```sh
xcode-select --install   # wait for it to finish
git clone https://github.com/z3rb/dotfiles ~/dotfiles
cd ~/dotfiles && ./bootstrap.sh work      # or: play
```

The profile is remembered, so later `make` commands don't need it. To change it,
run `make brew PROFILE=play`. Packages are listed in `brew/`.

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
