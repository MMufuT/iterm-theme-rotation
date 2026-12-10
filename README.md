# iterm-theme-rotation

Random iTerm2 color preset on each app launch, plus `themes`, a small theme tool suite.

## Install

1. Import the presets named in `favorites.txt` into iTerm2.
2. Add this near the top of `~/.zshrc` (above Powerlevel10k instant prompt):

       source /path/to/iterm-theme-rotation/rotate.zsh

3. To stop new tabs flashing the old colors, open a new shell, then in iTerm2 go
   to Settings > Profiles, select `Theme Rotation`, and choose Other Actions >
   Set as Default. It inherits everything but colors from your `Default` profile.

## Use

Quit and reopen iTerm2 for a new random theme (never the previous one).

Run `themes` for a menu, or go straight to a tool:

| Command | What it does |
|---|---|
| `themes favorites` | Pick from your favorites (`favorites.txt`) with live preview |
| `themes history` | Last 100 theme loads with Eastern time, newest at the bottom |
| `themes all` | Pick from every installed scheme in iTerm2-Color-Schemes |
| `themes install` | Import schemes that aren't installed yet, skipping the rest |

Press `f` in any picker to add or remove a favorite (marked ★). Random
rotation picks from favorites.

Previews apply to every open iTerm2 tab and pane. Only Enter and launch
rotation are recorded in history. `all` and `install` download the schemes from
[iTerm2-Color-Schemes](https://github.com/mbadolato/iTerm2-Color-Schemes) into
`schemes/` (gitignored), and again only when that repo has new commits, so new
themes show up on their own. Offline, the last download is used.

Not supported inside tmux. State is kept in `~/.config/iterm-theme-rotation`.
