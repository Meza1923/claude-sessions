#!/usr/bin/env bash
# Install the claude-sessions command by linking it into ~/.local/bin.
# Safe to re-run; `git pull` updates the command without re-running.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"
DEST="$BIN_DIR/claude-sessions"

mkdir -p "$BIN_DIR"
chmod +x "$REPO/claude-sessions"

if [ -e "$DEST" ] && [ ! -L "$DEST" ]; then
  echo "ERROR: $DEST exists and is not a link - remove it and re-run." >&2
  exit 1
fi
ln -sfn "$REPO/claude-sessions" "$DEST"
echo "link  $DEST -> $REPO/claude-sessions"

# Clean up the skill link left by older versions of this repo.
OLD_SKILL="$HOME/.claude/skills/claude-sessions"
if [ -L "$OLD_SKILL" ]; then
  rm "$OLD_SKILL"; echo "removed old skill link $OLD_SKILL"
fi

case ":$PATH:" in *":$BIN_DIR:"*) ;; *) echo "NOTE: add $BIN_DIR to your PATH";; esac
