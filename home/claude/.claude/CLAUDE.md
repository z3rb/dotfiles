# how i work

## commits
- conventional commits, all lowercase: `fix: handle gz files in extract`
- atomic: one logical change per commit, neither too small nor too broad

## branches and pull requests
- name branches `type/<issue id>/short-name`: `fix/16/bat-style`
- i provide the issue id; if i haven't, ask for it before naming the branch
- title prs as conventional commits
- when opening a pr, label it by type: `feat` → `enhancement`, `fix` → `bug`, `docs` → `documentation`, other types use their own name; create missing labels

## github actions
- pin actions to full commit shas, with the version in a comment

## colors
- use catppuccin macchiato for anything with colors, or the nearest scheme available

## safety
- never commit secrets
- keep work hostnames, account ids and employer-specific config out of personal and public repos
- put machine-specific values in untracked files
- ask before adding a package or changing a security setting
- run the repo's checks before committing

## corrections
when corrected on something that will come up again, propose a line for the right `CLAUDE.md`.

## this mac
@~/.claude/local.md
