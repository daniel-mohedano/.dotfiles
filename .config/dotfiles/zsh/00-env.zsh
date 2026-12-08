# Environment shared by every machine.

# `typeset -U path` keeps array free of duplicate entries.
typeset -U path
path=(
    "$HOME/.cargo/bin"    # rustup shims: cargo, rustc, rustup
    "$HOME/bin"           # hand-written scripts
    "$HOME/.local/bin"    # pipx/uv/npm -g, and most installers
    "/usr/local/bin"      # manual installs; Homebrew on Intel macs
    $path
)
export PATH

export EDITOR="nvim"

# oh-my-zsh installation directory
export ZSH="$HOME/.oh-my-zsh"

# zsh-vi-mode settings - plugin switches to vi mode itself on first prompt
ZVM_VI_INSERT_ESCAPE_BINDKEY=kj
