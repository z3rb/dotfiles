export HOMEBREW_NO_ENV_HINTS=1

# fzf: list files with fd (hidden included, .gitignore respected), preview with bat
if command -v fd > /dev/null 2>&1; then
  export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
fi
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:200 {}'"

export RIPGREP_CONFIG_PATH="$HOME/.config/ripgrep/config"

export AWS_PAGER=""
export TENV_AUTO_INSTALL=true
export PATH="$PATH:$HOME/go/bin"
export TEALDEER_CONFIG_DIR="$HOME/.config/tealdeer"
