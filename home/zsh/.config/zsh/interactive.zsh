# history
HISTFILE="$HOME/.zsh_history"
HISTSIZE=1000000
SAVEHIST=1000000

setopt appendhistory
setopt extendedhistory
setopt hist_ignore_all_dups
setopt hist_ignore_space
setopt hist_reduce_blanks
setopt hist_verify
setopt share_history

# Plugins
[[ -f /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && \
  source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# Completions
autoload -Uz compinit && compinit
# ignore case, and pick from a menu with the arrow keys
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' menu select
# selected entry in catppuccin macchiato: text on surface1
zstyle ':completion:*' list-colors 'ma=48;2;73;77;100;38;2;202;211;245'
command -v ruff > /dev/null 2>&1 && eval "$(ruff generate-shell-completion zsh)"
command -v uv > /dev/null 2>&1 && eval "$(uv generate-shell-completion zsh)"
command -v zoxide > /dev/null 2>&1 && eval "$(zoxide init zsh)"

# fzf: ctrl-r history, ctrl-t files, alt-c cd. after compinit so it keeps tab
command -v fzf > /dev/null 2>&1 && source <(fzf --zsh)

# up and down search history for what's already typed. these widget names are
# ones zsh-autosuggestions knows to clear its suggestion on
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
for key in '^[[A' '^[OA'; do bindkey "$key" up-line-or-beginning-search; done
for key in '^[[B' '^[OB'; do bindkey "$key" down-line-or-beginning-search; done
unset key

# man pages through bat. here, not exports.zsh, so homebrew is on PATH
command -v bat > /dev/null 2>&1 && export MANPAGER="bat -plman"

# eza aliases. anything already defined in aliases.zsh wins
if command -v eza > /dev/null 2>&1; then
  (( $+aliases[ls] )) || alias ls='eza --group-directories-first'
  (( $+aliases[ll] )) || alias ll='eza -la --group-directories-first --git'
  (( $+aliases[lt] )) || alias lt='eza --tree --level=2'
fi

# prompt
if command -v starship > /dev/null 2>&1; then
  eval "$(starship init zsh)"
else
  autoload -Uz colors && colors
  PROMPT='%F{green}%n@%m%f:%F{blue}%~%f %# '
fi

# untracked, machine-specific settings
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"

# syntax highlighting must load last, after its theme
[[ -f "$HOME/.config/zsh/catppuccin-highlighting.zsh" ]] && source "$HOME/.config/zsh/catppuccin-highlighting.zsh"
[[ -f /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && \
  source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
