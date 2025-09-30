#!/bin/bash

# This script updates the repository with the latest config files.

# Define source paths (CHANGE THESE)
CLAUDE_COMMANDS_SRC="$HOME/.claude/commands/"

# Define destination paths (relative to this script)
CLAUDE_COMMANDS_DEST="./claude/commands/"

# --- Copying logic ---
echo "Syncing Claude commands..."
# The trailing slash on the source is important for rsync!
rsync -av --delete "$CLAUDE_COMMANDS_SRC" "$CLAUDE_COMMANDS_DEST"

echo "✅ Sync complete."
