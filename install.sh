#!/usr/bin/env bash
# Copies claude/CLAUDE.md, claude/settings.json and claude/skills/ into ~/.claude.
# Existing files are backed up to ~/.claude/backups/tooling-<timestamp>/ first.
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)/claude"
DEST="$HOME/.claude"
BAK="$DEST/backups/tooling-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$DEST/skills" "$BAK"

for f in CLAUDE.md settings.json; do
  [ -e "$DEST/$f" ] && cp "$DEST/$f" "$BAK/$f"
  cp "$SRC/$f" "$DEST/$f"
done

[ -d "$DEST/skills" ] && cp -R "$DEST/skills" "$BAK/skills"
cp -R "$SRC/skills/." "$DEST/skills/"
rm -f "$DEST/skills/.gitkeep"

echo "Synced to $DEST (backup in $BAK)"
