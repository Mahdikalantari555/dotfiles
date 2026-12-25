#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${HOME}/.config/codespace-dotfiles"
BIN_DIR="${HOME}/.local/bin"

mkdir -p "$CONFIG_DIR" "$BIN_DIR"

# Keep the managed shell configuration in one predictable location.
install -m 0644 "$DOTFILES_DIR/shell/common.sh" "$CONFIG_DIR/common.sh"
install -m 0755 "$DOTFILES_DIR/bin/cs-info" "$BIN_DIR/cs-info"
install -m 0755 "$DOTFILES_DIR/bin/zip-output" "$BIN_DIR/zip-output"

# Add a single source block; safe to rerun and does not replace existing profiles.
add_source_block() {
  local profile="$1"
  local marker="# >>> codespace-dotfiles >>>"
  touch "$profile"
  if ! grep -Fq "$marker" "$profile"; then
    cat >> "$profile" <<'EOF'

# >>> codespace-dotfiles >>>
[ -f "$HOME/.config/codespace-dotfiles/common.sh" ] && source "$HOME/.config/codespace-dotfiles/common.sh"
# <<< codespace-dotfiles <<<
EOF
  fi
}
add_source_block "$HOME/.bashrc"
if [ -f "$HOME/.zshrc" ]; then
  add_source_block "$HOME/.zshrc"
fi

# Sensible, non-destructive Git defaults.
git config --global init.defaultBranch main
git config --global fetch.prune true
git config --global pull.ff only
git config --global core.autocrlf input
git config --global alias.st "status --short --branch"
git config --global alias.co checkout
git config --global alias.br branch
git config --global alias.last "log -1 --oneline --decorate"

# Optional AI CLIs. Nothing is installed unless explicitly requested.
if command -v npm >/dev/null 2>&1; then
  [ "${INSTALL_CLAUDE_CODE:-0}" = "1" ] && npm install -g @anthropic-ai/claude-code
  [ "${INSTALL_GEMINI_CLI:-0}" = "1" ] && npm install -g @google/gemini-cli
  [ "${INSTALL_CODEX_CLI:-0}" = "1" ] && npm install -g @openai/codex
fi

echo "Codespaces dotfiles installed."
echo "Restart the terminal or run: source ~/.bashrc"
