#!/usr/bin/env bash
# Symlink dotfiles into $HOME. Existing files are moved to <file>.backup.
set -euo pipefail
DOTFILES="$(cd "$(dirname "$0")" && pwd)"

link() {
  local src="$DOTFILES/$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo "ok      $dest"; return
  fi
  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mv "$dest" "$dest.backup"; echo "backup  $dest -> $dest.backup"
  fi
  ln -s "$src" "$dest"; echo "linked  $dest"
}

link zsh/.zshrc              "$HOME/.zshrc"
link zsh/.zprofile           "$HOME/.zprofile"
link git/.gitconfig          "$HOME/.gitconfig"
link git/.gitignore_global   "$HOME/.gitignore_global"
link vim/.vimrc              "$HOME/.vimrc"
link ssh/config              "$HOME/.ssh/config"
chmod 700 "$HOME/.ssh"

# LaunchAgents: copied, not symlinked (launchd can refuse symlinked plists)
for plist in "$DOTFILES"/macos/LaunchAgents/*.plist; do
  name="$(basename "$plist")"; dest="$HOME/Library/LaunchAgents/$name"
  mkdir -p "$HOME/Library/LaunchAgents"
  cp "$plist" "$dest"
  launchctl unload "$dest" 2>/dev/null || true
  launchctl load "$dest"
  echo "loaded  $name"
done

if [ ! -f "$HOME/.gitconfig.local" ]; then
  cat > "$HOME/.gitconfig.local" <<'LOCAL'
[user]
	name = Your Name
	email = you@example.com
LOCAL
  echo "created ~/.gitconfig.local -- edit it with your name and email"
fi

if [ "${1:-}" = "--brew" ]; then
  if ! command -v brew >/dev/null; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv 2>/dev/null || /usr/local/bin/brew shellenv)"
  fi
  brew bundle --file="$DOTFILES/homebrew/Brewfile"
fi

echo "Done. Open a new terminal to load the shell config."
