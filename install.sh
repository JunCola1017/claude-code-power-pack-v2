#!/usr/bin/env bash
# Install claude-code-hooks into ~/.claude/

set -euo pipefail

CLAUDE_DIR="${CLAUDE_DIR:-$HOME/.claude}"
HOOKS_DIR="$CLAUDE_DIR/hooks"
SETTINGS_FILE="$CLAUDE_DIR/settings.json"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"

# Verify jq is installed (required by hook scripts).
if ! command -v jq >/dev/null 2>&1; then
  echo "Error: jq is required. Install with:"
  echo "  brew install jq           # Mac"
  echo "  sudo apt install jq       # Ubuntu/Debian"
  exit 1
fi

mkdir -p "$HOOKS_DIR"

# Copy hook scripts and make them executable.
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cp "$SCRIPT_DIR"/hooks/*.sh "$HOOKS_DIR/"
chmod +x "$HOOKS_DIR"/*.sh
echo "Installed 6 hook scripts to $HOOKS_DIR"

# Back up existing settings.
if [ -f "$SETTINGS_FILE" ]; then
  BACKUP="$SETTINGS_FILE.backup-$TIMESTAMP.json"
  cp "$SETTINGS_FILE" "$BACKUP"
  echo "Backed up existing settings to $BACKUP"
fi

# Write new settings (replaces existing).
cp "$SCRIPT_DIR/settings.json" "$SETTINGS_FILE"
echo "Wrote new settings to $SETTINGS_FILE"

echo ""
echo "Installation complete. Restart Claude Code to apply."
echo "To revert: mv $SETTINGS_FILE.backup-*.json $SETTINGS_FILE"
