# Manifest

Collected on 2026-05-01.

## local-macos

Home files:

- `.gitconfig`
- `.tmux.conf`
- `.zprofile`
- `.zshenv`
- `.zshrc`

Config directories:

- `config/ghostty`
  - `config`
  - `ssh-terminal.sh`
  - `tmux.sh`
  - themes: `AtomOneDark`, `AtomOneLight`, `ZedOneDark`, `ZedOneLight`, `dayfox`, `nightfox`, `nordfox`
  - `backgrounds/.gitkeep`
- `config/nvim`
  - LazyVim starter files
  - `ftplugin/markdown.lua`
  - `lua/config/*`
  - `lua/plugins/example.lua`
  - `lua/plugins/markdown.lua`
  - `lazy-lock.json`

## wyd-l40s

Home files:

- `.gitconfig`
- `.tmux.conf`
- `.zshenv`
- `.zshrc`

Config directories:

- `config/nvim`
  - LazyVim starter files
  - `lua/config/*`
  - `lua/plugins/example.lua`
  - `lua/plugins/yazi.lua`
  - `lazy-lock.json`

## Excluded

- SSH material: `.ssh`, keys, `known_hosts`, `authorized_keys`
- Shell histories and session dumps
- `.env` files and key/certificate files
- Neovim `.git` directories and generated plugin output
- Ghostty background images

## Redactions

- `wyd-l40s/home/.zshrc`
  - `ANTHROPIC_BASE_URL`
  - `ANTHROPIC_AUTH_TOKEN`
