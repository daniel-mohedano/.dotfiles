# theme state
[ -f "$HOME/.theme-set" ] && source "$HOME/.theme-set"

# prompt
if command -v starship >/dev/null 2>&1; then
    eval "$(starship init zsh --print-full-init)"
fi

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
