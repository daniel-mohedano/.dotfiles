# dotfiles

Dotfiles configuration. 

The configuration files are managed using [GNU Stow](https://www.gnu.org/software/stow/), which automatically setups the symlinks for all the dotfiles with the following command:

```
stow .
```

Configuration using:
- `zsh`: shell
    - [`oh-my-zsh`](https://ohmyz.sh): zsh configuration framework
        - [`zsh-autosuggestions`](https://github.com/zsh-users/zsh-autosuggestions)
        - [`zsh-syntax-highlighting`](https://github.com/zsh-users/zsh-syntax-highlighting)
        - [`zsh-vi-mode`](https://github.com/jeffreytse/zsh-vi-mode)
    - [`starship`](https://starship.rs/): shell prompt
    - settings split across `.config/dotfiles/zsh/` (`00-env`, `10-omz`, `20-tools`, `30-aliases`)
    - `~/.config-work`, sourced if present, for machine-specific bits (untracked)
- [`eza`](https://github.com/eza-community/eza): `ls` alternative
- [`neovim`](https://neovim.io): editor, configured with [`LazyVim`](https://www.lazyvim.org/) (needs neovim >= 0.12)
- [`ghostty`](https://ghostty.org): terminal
- [`tmux`](https://github.com/tmux/tmux): terminal multiplexer
    - [`tpm`](https://github.com/tmux-plugins/tpm): tmux plugin manager, plugins live in `~/.tmux/plugins`
- `theme light|dark`: switches ghostty, tmux, starship and neovim colors
