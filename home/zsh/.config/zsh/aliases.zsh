# loaded before functions.zsh: an alias must not share a function's name.
# work-only or private aliases go in ~/.zshrc.local

# moving around. z is zoxide, set up in interactive.zsh
alias ..='z ..'
alias ...='z ../..'

# git
alias g='git'
alias gst='git status --short --branch'
alias ga='git add'
alias gap='git add --patch'
alias gc='git commit'
alias gca='git commit --amend'
alias gd='git diff'
alias gds='git diff --staged'
alias gl='git log --oneline --graph --decorate -20'
alias gb='git branch'
alias gswc='git switch --create'
alias gf='git fetch'
alias gpl='git pull'
alias gp='git push'
alias gpf='git push --force-with-lease'
alias gsta='git stash push'
alias gstp='git stash pop'

# github
alias prc='gh pr create'
alias prv='gh pr view --web'
alias prs='gh pr status'
