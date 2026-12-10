# Source this from ~/.zshrc. Applies a random color preset from favorites.txt once
# per iTerm2 launch (new tabs and splits match), and defines `themes`.
typeset -g ITERM_THEME_REPO=${${(%):-%x}:A:h}

source $ITERM_THEME_REPO/history.zsh
source $ITERM_THEME_REPO/profile.zsh
themes() { "$ITERM_THEME_REPO/bin/themes" "$@" }

() {
  emulate -L zsh
  [[ -o interactive && -t 1 && $TERM_PROGRAM == iTerm.app && -z $TMUX ]] || return 0

  local state_dir=${ITERM_THEME_STATE_DIR:-$HOME/.config/iterm-theme-rotation}
  local -a themes pool
  themes=( ${(f)"$(grep -Ev '^[[:space:]]*(#|$)' $ITERM_THEME_REPO/favorites.txt 2>/dev/null)"} )
  (( $#themes )) || return 0

  # Identifies this run of the app by its process id and start time.
  local launch
  launch=$(ps -axo pid=,lstart=,comm= | awk '/\/MacOS\/iTerm2$/ {print $1, $2, $3, $4, $5, $6; exit}')
  [[ -n $launch ]] || return 0

  zmodload zsh/system || return 0
  mkdir -p $state_dir
  : >>| $state_dir/lock
  local fd last theme
  # The lock stops several restored tabs from each picking a different theme.
  zsystem flock -t 2 -f fd $state_dir/lock || return 0
  [[ -r $state_dir/state ]] && { IFS= read -r last; IFS= read -r theme } < $state_dir/state
  if [[ $last != "$launch" ]]; then
    # Random, but never the same theme twice in a row.
    pool=( ${themes:#${(b)theme}} )
    (( $#pool )) || pool=( $themes )
    local rand=$(od -An -N4 -tu4 /dev/urandom)
    theme=$pool[$(( ${rand// /} % $#pool + 1 ))]
    print -r -- "$launch"$'\n'"$theme" >| $state_dir/state
    theme_history_add "$theme"
    theme_profile_write "$theme"
  elif [[ ! -e $theme_profile_file ]]; then
    theme_profile_write "$theme"
  fi
  zsystem flock -u $fd

  printf '\e]1337;SetColors=preset=%s\a' "$theme"
}
