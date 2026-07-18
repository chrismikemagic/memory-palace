#!/bin/sh
# Nightly event-driven ingest: diff the last day's git activity across the user's
# repos against the wiki's log.md and file anything the wiki missed. Git history is
# ground truth for what shipped; this closes the "work happened outside a Claude
# session" blind spot. Adjust MEMDIR and REPO_GLOBS.
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
export CLAUDE_WIKI_HEADLESS=1
MEMDIR="{{MEMORY_DIR}}"
LOG="$HOME/memory-wiki-ingest.log"
SCAN="$MEMDIR/.gitlog-scan.txt"

: > "$SCAN"
for d in {{REPO_GLOBS, e.g. "$HOME"/Projects/*/ "$HOME"/Repo/*/}}; do
  [ -d "$d/.git" ] || continue
  out=$(git -C "$d" log --all --since="26 hours ago" --pretty="format:%h %ad %s" --date=short 2>/dev/null)
  [ -n "$out" ] && printf "== %s ==\n%s\n\n" "$d" "$out" >> "$SCAN"
done

if [ ! -s "$SCAN" ]; then rm -f "$SCAN"; exit 0; fi

cd "$MEMDIR" || exit 1
claude --permission-mode acceptEdits \
  --allowedTools "Read,Edit,Write,Grep,Glob,Bash(git:*)" \
  -p "You are the nightly git-log INGEST for the memory wiki at $MEMDIR (agent definition: ~/.claude/agents/wiki-librarian.md; schema: wiki-conventions.md; read both first). The file $SCAN lists the last day's commits across the user's repos: ground truth of what shipped. Compare against log.md and the owning entity pages. File anything the wiki missed per the INGEST rules: dated log.md one-liners for real ships (not trivial commits), updated status lines on owning pages, [Verified <date>] provenance since git history IS the observation. Do NOT invent detail beyond commit messages; a big untracked change gets a [!STALE] banner requesting proper backfill, not guesses. Never touch spend caps, prices, or standing rules. Delete $SCAN when done, then git add -A && git commit." >> "$LOG" 2>&1
