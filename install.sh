#!/usr/bin/env bash
# Installs personal config into a fresh Codespace (or any Linux box).
# Run automatically by GitHub Codespaces when this repo is selected
# as the dotfiles repository. Idempotent: safe to re-run.
set -uo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "==> tmux.conf"
if [ -f "$HOME/.tmux.conf" ] && ! cmp -s "$DOTFILES_DIR/tmux.conf" "$HOME/.tmux.conf"; then
  cp "$HOME/.tmux.conf" "$HOME/.tmux.conf.bak.$(date +%s)"
fi
cp "$DOTFILES_DIR/tmux.conf" "$HOME/.tmux.conf"

echo "==> shell additions (~/.bashrc)"
touch "$HOME/.bashrc"
if ! grep -q "dotfiles:opencode-path" "$HOME/.bashrc"; then
  cat >> "$HOME/.bashrc" <<'EOF'

# dotfiles:opencode-path
export PATH="$HOME/.opencode/bin:$PATH"
alias oc=opencode
alias ll='ls -la'
alias gs='git status --short --branch'
export EDITOR=vi
EOF
fi

echo "==> opencode config (only if none exists)"
mkdir -p "$HOME/.config/opencode"
if [ ! -e "$HOME/.config/opencode/opencode.json" ] && [ ! -e "$HOME/.config/opencode/opencode.jsonc" ]; then
  cp "$DOTFILES_DIR/opencode.json" "$HOME/.config/opencode/opencode.json"
fi

echo "==> OpenCode binary"
if command -v opencode >/dev/null 2>&1; then
  echo "opencode already present: $(opencode --version 2>/dev/null | head -1)"
elif [ "${SKIP_OPENCODE_INSTALL:-0}" = "1" ]; then
  echo "SKIP_OPENCODE_INSTALL=1: skipping"
else
  curl -fsSL https://opencode.ai/install | bash || echo "WARN: opencode install failed (non-fatal)"
fi

echo "dotfiles installed OK"
