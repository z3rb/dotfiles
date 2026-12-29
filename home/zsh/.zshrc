# loaded in this order. aliases.zsh is optional
for name in env aliases functions interactive; do
  [[ -f "$HOME/.config/zsh/$name.zsh" ]] && source "$HOME/.config/zsh/$name.zsh"
done
unset name
