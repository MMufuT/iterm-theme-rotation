# Keeps the last 100 theme loads as "epoch<TAB>preset name", oldest first.
theme_history_add() {
  local dir=${ITERM_THEME_STATE_DIR:-$HOME/.config/iterm-theme-rotation}
  zmodload zsh/datetime
  mkdir -p $dir
  print -r -- "$EPOCHSECONDS"$'\t'"$1" >> $dir/history
  tail -n 100 $dir/history >| $dir/history.tmp && mv -f $dir/history.tmp $dir/history
}
