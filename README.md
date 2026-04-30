# Dotfiles

This repository collects the public-safe configuration files from:

- `local-macos`: current macOS workstation
- `wyd-l40s`: Ubuntu server reachable as `wyd-l40s`

The layout mirrors each machine's home directory and XDG config directory:

```text
local-macos/
  home/                 # ~/.zshrc, ~/.tmux.conf, ~/.gitconfig, ...
  config/ghostty/       # ~/.config/ghostty
  config/nvim/          # ~/.config/nvim

wyd-l40s/
  home/                 # ~/.zshrc, ~/.tmux.conf, ~/.gitconfig, ...
  config/nvim/          # ~/.config/nvim
```

## Restore Examples

Copy files deliberately rather than blindly overwriting a live setup.

```sh
# macOS shell/tmux/git
cp -i local-macos/home/.zshrc ~/.zshrc
cp -i local-macos/home/.zprofile ~/.zprofile
cp -i local-macos/home/.zshenv ~/.zshenv
cp -i local-macos/home/.tmux.conf ~/.tmux.conf
cp -i local-macos/home/.gitconfig ~/.gitconfig

# macOS app configs
rsync -a local-macos/config/ghostty/ ~/.config/ghostty/
rsync -a local-macos/config/nvim/ ~/.config/nvim/

# wyd-l40s configs, when running on that server
cp -i wyd-l40s/home/.zshrc ~/.zshrc
cp -i wyd-l40s/home/.zshenv ~/.zshenv
cp -i wyd-l40s/home/.tmux.conf ~/.tmux.conf
cp -i wyd-l40s/home/.gitconfig ~/.gitconfig
rsync -a wyd-l40s/config/nvim/ ~/.config/nvim/
```

## Public Safety Notes

The repository intentionally excludes:

- SSH keys, SSH config, `known_hosts`, shell histories, `.env` files, and credential stores.
- Neovim nested `.git` metadata and plugin/cache output.
- Ghostty background image assets. Put local backgrounds back under `local-macos/config/ghostty/backgrounds/` if you need them.

The `wyd-l40s` zsh config had Anthropic-related environment variables. The private values were replaced with commented placeholders before publishing.

See [docs/manifest.md](docs/manifest.md) for the collected file inventory.
