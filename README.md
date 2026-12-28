# mac-configs

My macOS configs.

| Path | What |
|---|---|
| `KEYBINDS-CHEATSHEET.md` | Keybinds cheat sheet |
| `COMMANDS-CHEATSHEET.md` | Terminal commands cheat sheet |
| `macos/LaunchAgents/com.local.KeyRemapping.plist` | Swaps `§ ±` with `` ` ~ ``; Dictation (mic) key acts as F5. Reapplied at login |
| `macos/defaults.sh` | Turns off auto-correct, auto-capitalization and smart quotes/dashes/periods; disables unwanted system shortcuts; dark mode; screenshots to `~/Pictures/Screenshots`; Finder icons snap to grid; hidden files show in open/save dialogs but not in Finder; `Pictures` and `Pictures/Screenshots` sort by newest created; Spaces stay in a fixed order; F13 opens Notification Center |
| `bin/clear-notifications.applescript` | Clears all notifications; bound to F14 with skhd (copied to `~/.local/bin/`) |
| [`macos/screen-layout.md`](macos/screen-layout.md) | Reference, not installed: how the three displays are arranged, which app goes on each, and a command to re-capture the layout |

## Install

Needs Homebrew (for skhd).

```bash
git clone https://github.com/NonerDude/mac-configs.git ~/mac-configs
~/mac-configs/install.sh
```

Then log out and back in (or restart) so every setting takes effect.

The first time F14 runs, macOS asks to give skhd Accessibility access (System Settings → Privacy & Security → Accessibility). The script needs it to press "Clear All".
