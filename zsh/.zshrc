# ---- History ----
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS

# ---- Behaviour ----
setopt AUTO_CD INTERACTIVE_COMMENTS NO_BEEP
bindkey -e                                   # emacs keys (ctrl-a / ctrl-e)
bindkey '^[[A' history-search-backward       # up arrow searches by prefix
bindkey '^[[B' history-search-forward

# ---- Completion ----
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'   # case-insensitive
zstyle ':completion:*' menu select

# ---- Environment ----
export EDITOR=vim
export LANG=en_US.UTF-8
export PATH="$HOME/.local/bin:$PATH"

# ---- Aliases ----
alias ll='ls -lAhG'
alias ..='cd ..'
alias ...='cd ../..'
alias g='git'
alias gs='git status -sb'
alias reload='exec zsh'
alias flushdns='sudo dscacheutil -flushcache && sudo killall -HUP mDNSResponder'
alias showfiles='defaults write com.apple.finder AppleShowAllFiles -bool true && killall Finder'
alias hidefiles='defaults write com.apple.finder AppleShowAllFiles -bool false && killall Finder'
alias brewup='brew update && brew upgrade && brew cleanup'
command -v eza >/dev/null && alias ls='eza' && alias ll='eza -la --git'
command -v bat >/dev/null && alias cat='bat --paging=never'

# ---- Tools (loaded only if installed) ----
command -v starship >/dev/null && eval "$(starship init zsh)"
command -v zoxide   >/dev/null && eval "$(zoxide init zsh)"
command -v fzf      >/dev/null && source <(fzf --zsh) 2>/dev/null
[ -n "$HOMEBREW_PREFIX" ] && {
  [ -f "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ] && \
    source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
  [ -f "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ] && \
    source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
}

# Machine-specific overrides (not tracked)
[ -f ~/.zshrc.local ] && source ~/.zshrc.local
