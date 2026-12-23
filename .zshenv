# Loaded for every zsh invocation (scripts, subshells, interactive).
# Keep this file minimal: just paths and variables needed everywhere.

# Resolve the real dotfiles directory by following the ~/.zshenv symlink,
# so this works no matter where the repo is checked out.
export DOTFILES_PATH=${$(realpath ~/.zshenv):h}
export PRIVATE_DOTFILES_PATH="$DOTFILES_PATH/private"

# Standalone custom scripts
export PATH="$DOTFILES_PATH/zsh/bin:$PATH"

# Homebrew
if [[ -d /opt/homebrew/bin ]]; then
  export PATH="/opt/homebrew/bin:/opt/homebrew/sbin:$PATH"
fi

# mise (Node.js version manager). Shims make the pinned tools available to
# non-interactive shells too (scripts, editors); interactive shells also run
# `mise activate` from .zshrc.
export MISE_SHIMS="${MISE_DATA_DIR:-$HOME/.local/share/mise}/shims"
export PATH="$MISE_SHIMS:$PATH"

# Rust / Cargo
[[ -f "$HOME/.cargo/env" ]] && source "$HOME/.cargo/env"

# uv / user-local binaries
export PATH="$HOME/.local/bin:$PATH"

# Private environment (private submodule)
[[ -f "$PRIVATE_DOTFILES_PATH/.zshenv" ]] && source "$PRIVATE_DOTFILES_PATH/.zshenv"
