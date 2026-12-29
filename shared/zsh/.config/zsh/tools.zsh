# man pages through bat. here, not exports.zsh, so homebrew is on PATH
command -v bat > /dev/null 2>&1 && export MANPAGER="bat -plman"

# eza aliases. anything already defined in aliases.zsh wins
if command -v eza > /dev/null 2>&1; then
  (( $+aliases[ls] )) || alias ls='eza --group-directories-first'
  (( $+aliases[ll] )) || alias ll='eza -la --group-directories-first --git'
  (( $+aliases[lt] )) || alias lt='eza --tree --level=2'
fi
