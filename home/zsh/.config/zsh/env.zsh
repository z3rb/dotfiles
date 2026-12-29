export HOMEBREW_NO_ENV_HINTS=1

# fzf: list with fd (hidden included, .gitignore respected), preview with bat and eza
if command -v fd > /dev/null 2>&1; then
  export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
fi
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:200 {}'"
export FZF_ALT_C_OPTS="--preview 'eza --tree --level=2 --color=always {}'"

export RIPGREP_CONFIG_PATH="$HOME/.config/ripgrep/config"

export AWS_PAGER=""
export TENV_AUTO_INSTALL=true
export PATH="$PATH:$HOME/go/bin"
export TEALDEER_CONFIG_DIR="$HOME/.config/tealdeer"

# catppuccin macchiato colors
# from https://github.com/catppuccin/fzf (mit license)
export FZF_DEFAULT_OPTS=" \
--color=bg+:#363A4F,bg:#24273A,spinner:#F4DBD6,hl:#ED8796 \
--color=fg:#CAD3F5,header:#ED8796,info:#C6A0F6,pointer:#F4DBD6 \
--color=marker:#B7BDF8,fg+:#CAD3F5,prompt:#C6A0F6,hl+:#ED8796 \
--color=selected-bg:#494D64 \
--color=border:#6E738D,label:#CAD3F5"
# no official theme: overlay0, a muted gray
export ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6e738d'
export EZA_CONFIG_DIR="$HOME/.config/eza"

# run `dot` from anywhere. appended, so graphviz's dot wins if installed
export PATH="$PATH:${${(%):-%x}:A:h:h:h:h:h}"
