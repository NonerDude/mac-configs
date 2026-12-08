# dotfiles

My favorite macOS configs: shell, git, Homebrew packages and system defaults.

## Layout

| Path | What | Linked to |
|---|---|---|
| `zsh/.zshrc` | Shell config, aliases, prompt | `~/.zshrc` |
| `zsh/.zprofile` | Login shell (Homebrew env) | `~/.zprofile` |
| `git/.gitconfig` | Git settings and aliases | `~/.gitconfig` |
| `git/.gitignore_global` | Global ignores (.DS_Store etc.) | `~/.gitignore_global` |
| `vim/.vimrc` | Minimal vim | `~/.vimrc` |
| `ssh/config` | SSH defaults with Keychain | `~/.ssh/config` |
| `homebrew/Brewfile` | CLI tools, apps, fonts | used by `brew bundle` |
| `macos/LaunchAgents/com.local.KeyRemapping.plist` | Swaps `§ ±` with `` ` ~ `` at every login | copied to `~/Library/LaunchAgents/` |
| `macos/defaults.sh` | Finder, Dock, keyboard, screenshots tweaks | run once |

Personal details (name, email, signing key) go in `~/.gitconfig.local`, which is **not** tracked.

## Install on a new Mac

```bash
git clone https://github.com/<you>/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh            # symlinks configs (backs up existing files to *.backup)
./install.sh --brew     # also installs Homebrew + Brewfile
./macos/defaults.sh     # apply macOS preferences (logs out some apps)
```

## Updating

- Save current Homebrew packages: `brew bundle dump --file=homebrew/Brewfile --force`
- Edit configs in `~/dotfiles`; the symlinks pick changes up immediately.

## Key remapping

`com.local.KeyRemapping` uses `hidutil` to swap the `§ ±` key (left of `1` on ISO/European keyboards) with the `` ` ~ `` key (next to left Shift). The swap works in both directions and is reapplied at every login. `install.sh` loads it.

To undo it until the next login: `hidutil property --set '{"UserKeyMapping":[]}'`
To remove it for good:

```bash
launchctl unload ~/Library/LaunchAgents/com.local.KeyRemapping.plist
rm ~/Library/LaunchAgents/com.local.KeyRemapping.plist
hidutil property --set '{"UserKeyMapping":[]}'
```
