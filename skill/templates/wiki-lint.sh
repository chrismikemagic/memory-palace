#!/bin/sh
# Weekly memory-wiki lint: headless Claude sweeps the wiki per wiki-conventions.md.
# Scoped permissions (no blanket bypass), claim verification sampling, 30-day expiry
# scan, and a 3-item digest written to a file for delivery. Adjust MEMDIR and PATH.
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
export CLAUDE_WIKI_HEADLESS=1
MEMDIR="{{MEMORY_DIR}}"
LOG="$HOME/memory-wiki-lint.log"
DIGEST="$MEMDIR/.last-lint-digest.txt"
cd "$MEMDIR" || exit 1

claude --permission-mode acceptEdits \
  --allowedTools "Read,Edit,Write,Grep,Glob,Bash(git:*),Bash(curl -sI:*),Bash(ls:*)" \
  -p "You are the weekly memory-wiki LINT run (agent definition: ~/.claude/agents/wiki-librarian.md; schema: $MEMDIR/wiki-conventions.md; read both first). Do the LINT job on $MEMDIR including the VERIFY sampling of (verify: ...) pointers (read-only commands only) and the 30-day EXPIRY SCAN. Never touch spend caps, prices, or standing rules. Finish with git add -A && git commit. FINALLY: write your DIGEST (the 3 highest-value items needing the user, one line each, plain text) to the file $DIGEST using the Write tool." >> "$LOG" 2>&1

# Deliver the digest. macOS notification shown below; swap for your channel
# (notify-send on Linux, a messaging app, email) as you prefer.
if [ -s "$DIGEST" ]; then
  command -v osascript >/dev/null && osascript -e "display notification \"$(head -c 200 "$DIGEST" | tr '\"' \"'\")\" with title \"Memory wiki lint\"" 2>/dev/null
  command -v notify-send >/dev/null && notify-send "Memory wiki lint" "$(head -c 200 "$DIGEST")" 2>/dev/null
fi
