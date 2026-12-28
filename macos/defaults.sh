#!/usr/bin/env bash
set -euo pipefail

# ---------------------------------------------------------------
# Text input: turn off automatic substitutions
# ---------------------------------------------------------------
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false   # double-space period
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false   # autocorrect
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false       # auto-capitalize
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false    # smart quotes
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false     # smart dashes

# ---------------------------------------------------------------
# System keyboard shortcuts you keep turned off
# ---------------------------------------------------------------
disable_hotkey() {
  defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add "$1" \
    '<dict><key>enabled</key><false/></dict>'
}

# Accessibility zoom / contrast / invert colors shortcuts
for id in 15 16 17 18 19 20 21 22 23 24 25 26; do
  disable_hotkey "$id"
done

disable_hotkey 52    # Turn Dock hiding on/off (Option-Cmd-D)
disable_hotkey 53    # Display brightness down
disable_hotkey 54    # Display brightness up
disable_hotkey 164   # Turn Do Not Disturb on/off
disable_hotkey 190   # Quick Note (fn-Q)
disable_hotkey 260   # Cmd-Esc system shortcut

# F13: Show Notification Center
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 163 \
  '<dict><key>enabled</key><true/><key>value</key><dict><key>parameters</key><array><integer>65535</integer><integer>105</integer><integer>8388608</integer></array><key>type</key><string>standard</string></dict></dict>'

# Apply shortcut changes without logging out (works on most macOS versions)
/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u 2>/dev/null || true

# ---------------------------------------------------------------
# Appearance and screenshots
# ---------------------------------------------------------------
defaults write NSGlobalDomain AppleInterfaceStyle -string "Dark"                 # dark mode

mkdir -p "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Pictures/Screenshots"
killall SystemUIServer 2>/dev/null || true

# ---------------------------------------------------------------
# Finder: snap icons to grid (desktop and icon-view windows)
# ---------------------------------------------------------------
for v in DesktopViewSettings FK_StandardViewSettings StandardViewSettings; do
  /usr/libexec/PlistBuddy -c "Set :$v:IconViewSettings:arrangeBy grid" ~/Library/Preferences/com.apple.finder.plist 2>/dev/null \
  || /usr/libexec/PlistBuddy -c "Add :$v:IconViewSettings:arrangeBy string grid" ~/Library/Preferences/com.apple.finder.plist
done
defaults write NSGlobalDomain AppleShowAllFiles -bool true                       # show hidden files in open/save dialogs
defaults write com.apple.finder AppleShowAllFiles -bool false                    # but keep them hidden in Finder
killall Finder 2>/dev/null || true

# ---------------------------------------------------------------
# Finder: Pictures and Screenshots in list view, newest created first
# ---------------------------------------------------------------
# These two folders only; the default view for other folders is unchanged.
osascript <<'EOF' || echo "Could not set the Pictures/Screenshots view; allow your terminal to control Finder and run again." >&2
set pics to POSIX path of (path to pictures folder)
repeat with p in {pics, pics & "Screenshots/"}
  set f to POSIX file (contents of p) as alias
  tell application "Finder"
    set w to make new Finder window to f
    set current view of w to list view
    set opts to list view options of w
    set c to column id creation date column of opts
    set visible of c to true
    set sort column of opts to c
    set sort direction of c to normal                                            # use "reversed" if oldest is on top
    delay 1
    close w
  end tell
end repeat
EOF

# ---------------------------------------------------------------
# Spaces: keep them in a fixed order
# ---------------------------------------------------------------
defaults write com.apple.dock mru-spaces -bool false                             # don't rearrange based on most recent use
killall Dock 2>/dev/null || true

echo "Done. Log out and back in (or restart) to finish applying everything."
