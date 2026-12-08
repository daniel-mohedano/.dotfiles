# Entry point. 
# The actual configuration lives in ~/.config/dotfiles/zsh/
for f in "$HOME"/.config/dotfiles/zsh/*.zsh(N); do
    source "$f"
done

# per-machine overrides (untracked)
[ -f "$HOME/.config-work" ] && source "$HOME/.config-work"
