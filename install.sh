#!/bin/sh
# Memory Palace installer: symlinks the skill into Claude Code's user scope.
set -e
REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILL_DIR="$HOME/.claude/skills"
mkdir -p "$SKILL_DIR"

if [ -e "$SKILL_DIR/memory-palace" ]; then
  echo "~/.claude/skills/memory-palace already exists; leaving it in place."
else
  ln -s "$REPO_DIR/skill" "$SKILL_DIR/memory-palace"
  echo "Linked skill: ~/.claude/skills/memory-palace -> $REPO_DIR/skill"
fi

echo
echo "Done. Open any Claude Code session and run:"
echo
echo "  /memory-palace"
echo
echo "Claude will look at your memory and projects, interview you, and build your wiki after you approve the plan."
