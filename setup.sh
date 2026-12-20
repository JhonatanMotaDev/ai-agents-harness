#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link_item() {
  local src="$1"
  local dst="$2"
  mkdir -p "$(dirname "$dst")"
  rm -rf "$dst"
  ln -s "$src" "$dst"
  echo "[OK] Symlink: $dst -> $src"
}

# OpenCode
link_item "$REPO_DIR/AGENTS.md" "$HOME/.config/opencode/AGENTS.md"

# Claude Code
link_item "$REPO_DIR/AGENTS.md" "$HOME/.claude/CLAUDE.md"
link_item "$REPO_DIR/skills" "$HOME/.claude/skills"

# AGY (Antigravity)
link_item "$REPO_DIR/AGENTS.md" "$HOME/.gemini/AGENTS.md"
link_item "$REPO_DIR/skills" "$HOME/.gemini/config/skills"

echo ""
echo "Setup concluido!"
