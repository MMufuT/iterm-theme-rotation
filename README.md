# iterm-theme-rotation

Random iTerm2 color preset on each app launch, plus an arrow-key theme picker.

## Install

1. Import the presets named in `themes.txt` into iTerm2.
2. Add this near the top of `~/.zshrc` (above Powerlevel10k instant prompt):

       source /path/to/iterm-theme-rotation/rotate.zsh

## Use

- Quit and reopen iTerm2 for a new random theme (never the previous one).
- Run `switch-theme`: up/down previews live, Enter keeps, q or Esc restores.
- The picker changes every open iTerm2 tab and pane.
- Edit `themes.txt` to change the list, one preset name per line.

Not supported inside tmux. State is kept in `~/.config/iterm-theme-rotation`.
