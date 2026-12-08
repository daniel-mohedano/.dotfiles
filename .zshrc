# PATH: user-writable locations first, then whatever the login shell started with.
# `typeset -U path` keeps the array (and so $PATH) free of duplicate entries.
typeset -U path
path=(
    "$HOME/.cargo/bin"    # rustup shims: cargo, rustc, rustup
    "$HOME/bin"           # hand-written scripts
    "$HOME/.local/bin"    # pipx/uv/npm -g, and most installers
    "/usr/local/bin"      # manual installs; Homebrew on Intel macs
    $path
)
export PATH

# custom configurations
#[ -f ~/.config-tfm ] && source ~/.config-tfm
[ -f $HOME/.config-work ] && source $HOME/.config-work

# starship
[ -f ~/.theme-set ] && source ~/.theme-set
eval "$(starship init zsh --print-full-init)"

# exports
export EDITOR="nvim"

# path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# zsh-vi-mode settings; the plugin switches to vi mode itself on first prompt
ZVM_VI_INSERT_ESCAPE_BINDKEY=kj

plugins=(
    colored-man-pages
    git
    jsontools
    # ssh-agent
    zsh-autosuggestions
    zsh-syntax-highlighting
    zsh-vi-mode
)

source $ZSH/oh-my-zsh.sh

# >>> juliaup initialize >>>
# !! Contents within this block are managed by juliaup !!
path=("$HOME/.juliaup/bin" $path)
export PATH
# <<< juliaup initialize <<<

# User configuration
[ -f ~/.aliases ] && source ~/.aliases

# node: nvm costs ~0.12s per shell, but node/npm must be on PATH for tools that
# don't inherit this shell (nvim's ts_lsp), so it loads eagerly on purpose.
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
