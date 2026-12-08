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
