# Shared interactive shell configuration for GitHub Codespaces.
# This file is sourced by Bash and Zsh.

export PATH="$HOME/.local/bin:$PATH"

# Keep Python output readable in interactive sessions.
export PYTHONUNBUFFERED=1
export PIP_DISABLE_PIP_VERSION_CHECK=1

# Short, memorable commands.
alias ll='ls -alF'
alias la='ls -A'
alias gs='git status --short --branch'
alias gl='git log --oneline --decorate -12'
alias ..='cd ..'
alias ...='cd ../..'

# Use UTF-8 Python mode when supported.
pyutf8() {
  python -X utf8 "$@"
}
