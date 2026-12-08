#!/usr/bin/env bash
# Applies everything in this repo.
set -euo pipefail
DOTFILES="$(cd "$(dirname "$0")" && pwd)"

# Key remapping: swap § ± with ` ~
mkdir -p ~/Library/LaunchAgents
cp "$DOTFILES/macos/LaunchAgents/com.local.KeyRemapping.plist" ~/Library/LaunchAgents/
launchctl unload ~/Library/LaunchAgents/com.local.KeyRemapping.plist 2>/dev/null || true
launchctl load ~/Library/LaunchAgents/com.local.KeyRemapping.plist

# macOS settings
"$DOTFILES/macos/defaults.sh"
