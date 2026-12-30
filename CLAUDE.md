# dotfiles

Personal dotfiles for setting up new Macs. The repo is public.

## Layout
- `dot`: the entry point (`setup`, `update`, `brew`, `link`, `macos`, `check`)
- `home/<tool>/`: one Stow package per tool, mirroring `$HOME`
- `brew/Brewfile.{shared,work,play}`: Homebrew packages; a mac gets shared plus one profile
- `macos/defaults.sh`: macOS `defaults` settings
- `scripts/`: `brew.sh`, `link.sh`, `check.sh`, run by `dot`
- `.github/workflows/check.yml`: runs checks and linking on ubuntu
- `.github/workflows/macos.yml`: runs linking and macos settings on macos when mac-related files change

## Checks
- run `./dot check` before committing: shell syntax, shellcheck for bash, secret scan
- it needs `shellcheck` and `gitleaks`
- commit hooks in `.pre-commit-config.yaml` run it and more; don't skip them with `--no-verify`
- there is no test suite

## Rules
- never commit secrets, work hostnames, account ids or employer-specific config
- machine-specific values go in untracked files such as `~/.gitconfig.local`
- don't run `dot setup|update|brew|link|macos`, the scripts behind them or `stow` to test a change; they modify the Mac
- ask before adding a package or changing a security setting
- pin github actions to full commit shas, with the version in a comment

## Colors
- use catppuccin macchiato for anything with colors, or the nearest scheme available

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
