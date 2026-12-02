#!/usr/bin/env bash
# Link every skill in this repo into ~/.claude/skills and its commands into ~/.local/bin.
# Safe to re-run (e.g. after `git pull`).
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$HOME/.claude/skills"
BIN_DIR="$HOME/.local/bin"
mkdir -p "$SKILLS_DIR" "$BIN_DIR"

link() {  # link SOURCE DEST - refuses to overwrite a real file/dir
  if [ -e "$2" ] && [ ! -L "$2" ]; then
    echo "skip  $2 (exists and is not a link - remove it first)"; return
  fi
  ln -sfn "$1" "$2"; echo "link  $2 -> $1"
}

for skill in "$REPO"/skills/*/; do
  skill="${skill%/}"; name="$(basename "$skill")"
  link "$skill" "$SKILLS_DIR/$name"
  for f in "$skill"/*; do                 # executables become commands
    if [ -f "$f" ] && [ -x "$f" ]; then
      chmod +x "$f"; link "$f" "$BIN_DIR/$(basename "$f")"
    fi
  done
done

case ":$PATH:" in *":$BIN_DIR:"*) ;; *) echo "NOTE: add $BIN_DIR to your PATH";; esac
