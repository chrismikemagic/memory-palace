#!/bin/sh
# SessionEnd hook: auto-ingest durable facts from substantial Claude sessions into
# the wiki. Guards against recursion (headless wiki jobs set CLAUDE_WIKI_HEADLESS),
# small sessions, and runs at most every 30 minutes. Backgrounds the heavy work so
# session close is never blocked. Wire into ~/.claude/settings.json as:
#   "hooks": { "SessionEnd": [ { "hooks": [ { "type": "command",
#     "command": "/bin/sh ~/.claude/scripts/wiki-session-ingest.sh", "timeout": 15 } ] } ] }
[ -n "$CLAUDE_WIKI_HEADLESS" ] && exit 0

INPUT=$(cat)
TRANSCRIPT=$(printf '%s' "$INPUT" | jq -r '.transcript_path // empty' 2>/dev/null)
[ -n "$TRANSCRIPT" ] && [ -f "$TRANSCRIPT" ] || exit 0

SIZE=$(wc -c < "$TRANSCRIPT" | tr -d ' ')
[ "$SIZE" -gt 200000 ] || exit 0

MARKER="$HOME/.claude/scripts/.wiki-session-ingest.last"
if [ -f "$MARKER" ] && [ -n "$(find "$MARKER" -mmin -30 2>/dev/null)" ]; then exit 0; fi
touch "$MARKER"

MEMDIR="{{MEMORY_DIR}}"
LOG="$HOME/memory-wiki-session-ingest.log"
SNIP="$MEMDIR/.session-tail.jsonl"
tail -c 200000 "$TRANSCRIPT" > "$SNIP"

nohup sh -c "
export PATH=/opt/homebrew/bin:/usr/local/bin:\$PATH
export CLAUDE_WIKI_HEADLESS=1
cd '$MEMDIR' || exit 1
claude --permission-mode acceptEdits \
  --allowedTools 'Read,Edit,Write,Grep,Glob,Bash(git:*)' \
  -p 'You are the session-end INGEST for the memory wiki at $MEMDIR (agent definition: ~/.claude/agents/wiki-librarian.md; schema: wiki-conventions.md; read both first). The file $SNIP holds the tail of a just-ended session transcript (raw JSONL). Extract ONLY durable facts: ships, decisions, status flips, new entities, money changes, standing-rule changes the user stated. Ignore churn and anything already recorded. File per the INGEST rules with [Reported] provenance (transcripts are claims, not observations) unless the transcript shows a direct observation. If nothing durable, change nothing. Delete $SNIP when done, then git add -A && git commit only if you changed something.' >> '$LOG' 2>&1
" >/dev/null 2>&1 &
exit 0
