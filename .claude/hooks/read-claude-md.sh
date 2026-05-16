#!/usr/bin/env bash
set -euo pipefail

INPUT="$(cat)"
CWD="$(printf '%s' "$INPUT" | python3 -c 'import json,sys; print(json.load(sys.stdin).get("cwd",""))' 2>/dev/null || true)"

if [ -z "$CWD" ] || [ ! -d "$CWD" ]; then
  CWD="${CLAUDE_PROJECT_DIR:-$(pwd)}"
fi

DIR="$CWD"
CLAUDE_MD=""

while [ "$DIR" != "/" ]; do
  if [ -f "$DIR/CLAUDE.md" ]; then
    CLAUDE_MD="$DIR/CLAUDE.md"
    break
  fi
  DIR="$(dirname "$DIR")"
done

if [ -z "$CLAUDE_MD" ] && [ -n "${CLAUDE_PROJECT_DIR:-}" ] && [ -f "$CLAUDE_PROJECT_DIR/CLAUDE.md" ]; then
  CLAUDE_MD="$CLAUDE_PROJECT_DIR/CLAUDE.md"
fi

if [ -z "$CLAUDE_MD" ]; then
  exit 0
fi

printf 'Loaded project instructions from %s:\n\n' "$CLAUDE_MD"
cat "$CLAUDE_MD"
