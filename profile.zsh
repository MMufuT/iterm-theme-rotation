# Mirrors the current theme into an iTerm2 Dynamic Profile. When that profile is
# the default, new tabs open in the theme's colors before the shell has started.
theme_profile_file="$HOME/Library/Application Support/iTerm2/DynamicProfiles/iterm-theme-rotation.json"

theme_profile_write() {
  local dir=${ITERM_THEME_STATE_DIR:-$HOME/.config/iterm-theme-rotation}
  mkdir -p $dir ${theme_profile_file:h}
  # Built outside DynamicProfiles, since iTerm2 loads every file in that folder.
  local tmp=$dir/profile.$$.json
  defaults export com.googlecode.iterm2 - | python3 -I -c '
import json, plistlib, sys
colors = plistlib.loads(sys.stdin.buffer.read())["Custom Color Presets"][sys.argv[1]]
profile = {"Name": "Theme Rotation", "Guid": "iterm-theme-rotation",
           "Dynamic Profile Parent Name": "Default", **colors}
json.dump({"Profiles": [profile]}, sys.stdout, indent=2)
' "$1" >| $tmp 2>/dev/null && mv -f $tmp $theme_profile_file || { rm -f $tmp; return 1 }
}
