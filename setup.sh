#!/bin/bash
# Claude config setup — run once on each new machine
# Usage: bash setup.sh

set -e

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

echo "Setting up Claude config from $REPO_DIR..."

# Create ~/.claude if it doesn't exist
mkdir -p "$CLAUDE_DIR"

# Symlink commands directory
if [ -L "$CLAUDE_DIR/commands" ]; then
  echo "  commands symlink already exists, skipping"
elif [ -d "$CLAUDE_DIR/commands" ]; then
  echo "  WARNING: ~/.claude/commands is a real directory (not a symlink)"
  echo "  Backing up to ~/.claude/commands.bak"
  mv "$CLAUDE_DIR/commands" "$CLAUDE_DIR/commands.bak"
  ln -s "$REPO_DIR/commands" "$CLAUDE_DIR/commands"
  echo "  Symlinked commands"
else
  ln -s "$REPO_DIR/commands" "$CLAUDE_DIR/commands"
  echo "  Symlinked commands"
fi

echo ""
echo "Done. Commands available:"
ls "$REPO_DIR/commands"
