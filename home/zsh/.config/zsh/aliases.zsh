# loaded before functions.zsh: an alias must not share a function's name.
# work-only or private aliases go in ~/.zshrc.local

# moving around
alias ..='cd ..'
alias ...='cd ../..'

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

# terraform
alias tf='terraform'
alias tfi='terraform init'
alias tff='terraform fmt -recursive'
alias tfv='terraform validate'
alias tfp='terraform plan'
alias tfa='terraform apply'

# opentofu
alias ot='tofu'
alias oti='tofu init'
alias otf='tofu fmt -recursive'
alias otv='tofu validate'
alias otp='tofu plan'
alias ota='tofu apply'

# aws
alias awswho='aws sts get-caller-identity'
alias awsl='aws sso login'

# docker. not `dc`, which is a calculator
alias d='docker'
alias dps='docker ps'
alias di='docker images'
alias dco='docker compose'
alias dcu='docker compose up --detach'
alias dcd='docker compose down'
alias dcl='docker compose logs --follow'

# python
alias uvr='uv run'
alias rfc='ruff check'
alias rff='ruff format'

# go
alias gor='go run .'
alias gotest='go test ./...'
