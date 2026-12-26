#!/usr/bin/env bash

set -euo pipefail

GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo -e "${BLUE}Claude Code Review Tool - Installer${NC}"
echo ""

# Check if Claude CLI is installed
if ! command -v claude &> /dev/null; then
  echo -e "${RED}Warning:${NC} Claude CLI not found"
  echo "Install from: https://claude.ai/download"
  echo ""
  read -r -p "Continue installation anyway? (y/n) " -n 1 -r
  echo
  [[ ! $REPLY =~ ^[Yy]$ ]] && exit 0
fi

# Determine install location
if [ -w "/usr/local/bin" ]; then
  INSTALL_DIR="/usr/local/bin"
elif [ -w "$HOME/.local/bin" ]; then
  INSTALL_DIR="$HOME/.local/bin"
  mkdir -p "$INSTALL_DIR"
else
  INSTALL_DIR="$HOME/bin"
  mkdir -p "$INSTALL_DIR"
fi

# Copy script
echo "Installing to: $INSTALL_DIR"
cp "$SCRIPT_DIR/review_claude_code" "$INSTALL_DIR/"
chmod +x "$INSTALL_DIR/review_claude_code"

echo -e "${GREEN}✓${NC} Installed successfully!"
echo ""

# Check if in PATH
if [[ ":$PATH:" == *":$INSTALL_DIR:"* ]]; then
  echo -e "${GREEN}✓${NC} $INSTALL_DIR is in your PATH"
else
  echo -e "${RED}!${NC} $INSTALL_DIR is not in your PATH"
  echo "Add this to your ~/.bashrc or ~/.zshrc:"
  echo ""
  echo "  export PATH=\"\$PATH:$INSTALL_DIR\""
  echo ""
fi

# Offer to create sample config
read -r -p "Create sample .reviewrc config in home directory? (y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
  cat > "$HOME/.reviewrc" << 'EOF'
# Claude Code Review Configuration

# Custom rules to add to the review prompt
# CUSTOM_RULES="Focus on React hooks dependencies and TypeScript types"

# Skip patterns (pipe-separated)
SKIP_PATTERNS="*.lock|package-lock.json|yarn.lock|pnpm-lock.yaml|*.min.js|*.min.css|dist/*|build/*|coverage/*|.next/*|node_modules/*"

# Max diff size before warning (bytes)
MAX_DIFF_SIZE=100000
EOF
  echo -e "${GREEN}✓${NC} Created ~/.reviewrc"
fi

echo ""
echo "Usage: review_claude_code --help"
echo "Quick start: cd into a git repo and run 'review_claude_code'"
