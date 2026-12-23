# dotfiles

Personal dotfiles for setting up new Macs. The repo is public.

## Layout
- `zsh/`: Stow package, linked into `$HOME`
- `.config/`, `.gitconfig`, `.wezterm.lua`: not linked by Stow yet
- `packages/formulae.txt`, `packages/casks.txt`: Homebrew lists, one name per line
- `brew.sh`: installs and upgrades those lists
- `macos.sh`: macOS `defaults` settings
- `Makefile`: `make` runs `macos.sh`, then `brew.sh`; `make check` runs `scripts/check.sh`

## Checks
- run `make check` before committing: shell syntax, shellcheck for bash, secret scan
- it needs `shellcheck` and `gitleaks`
- there is no test suite

## Rules
- never commit secrets, work hostnames, account ids or employer-specific config
- machine-specific values go in untracked files such as `~/.gitconfig.local`
- don't run `make` (bootstrap), `brew.sh`, `macos.sh` or `stow` to test a change; they modify the Mac
- ask before adding a package or changing a security setting

## Commits
- conventional commits, all lowercase: `fix: handle gz files in extract`
- one logical change per commit

## Issues and branches
- open an issue before starting a change
- name branches `type/<issue number>/short-name`: `fix/16/bat-style`
- put `closes #<issue number>` in the pr body so merging closes the issue
- title prs as conventional commits
- when opening a pr, label it by type: `feat` → `enhancement`, `fix` → `bug`, `docs` → `documentation`, other types use their own name; create missing labels

## Corrections
When corrected on something that will come up again, propose a line for this file.
