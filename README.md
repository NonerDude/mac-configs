# dotfiles

My macOS configs.

| Path | What |
|---|---|
| `macos/LaunchAgents/com.local.KeyRemapping.plist` | Swaps `§ ±` with `` ` ~ ``, reapplied at login |
| `macos/defaults.sh` | Turns off auto-correct, auto-capitalization and smart quotes/dashes/periods; disables unwanted system shortcuts; dark mode; screenshots to `~/Pictures/Screenshots`; Finder icons snap to grid |

## Install

```bash
git clone https://github.com/NonerDude/dotfiles.git ~/dotfiles
~/dotfiles/install.sh
```

Then log out and back in (or restart) so every setting takes effect.
