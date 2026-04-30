[[ -r "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"

# Support a user-local zsh installation on hosts where zsh is unavailable
# system-wide. This is a no-op unless the local payload exists.
if [ -d "$HOME/.local/zsh/modules/5.8.1" ]; then
  module_path=("$HOME/.local/zsh/modules/5.8.1" $module_path)
fi
