#!/usr/bin/env bash
# Applies everything in this repo.
set -euo pipefail
DOTFILES="$(cd "$(dirname "$0")" && pwd)"

# Key remapping: swap § ± with ` ~, Dictation key -> F5
mkdir -p ~/Library/LaunchAgents
cp "$DOTFILES/macos/LaunchAgents/com.local.KeyRemapping.plist" ~/Library/LaunchAgents/
launchctl unload ~/Library/LaunchAgents/com.local.KeyRemapping.plist 2>/dev/null || true
launchctl load ~/Library/LaunchAgents/com.local.KeyRemapping.plist

# F14: clear all notifications (AppleScript run by skhd)
mkdir -p ~/.local/bin ~/.config/skhd
cp "$DOTFILES/bin/clear-notifications.applescript" ~/.local/bin/
brew install koekeishiya/formulae/skhd
grep -q 'clear-notifications' ~/.config/skhd/skhdrc 2>/dev/null || \
echo 'f14 : osascript ~/.local/bin/clear-notifications.applescript' >> ~/.config/skhd/skhdrc
skhd --start-service 2>/dev/null || skhd --restart-service
osascript ~/.local/bin/clear-notifications.applescript

# macOS settings
"$DOTFILES/macos/defaults.sh"
