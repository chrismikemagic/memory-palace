#!/bin/sh
# Weekly memory-wiki lint: headless Claude sweeps the wiki per wiki-conventions.md.
# Adjust MEMDIR and PATH for the machine. Uses the user's Claude Code usage.
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
MEMDIR="{{MEMORY_DIR}}"
LOG="$HOME/memory-wiki-lint.log"
cd "$MEMDIR" || exit 1

claude --dangerously-skip-permissions -p "You are the weekly memory-wiki LINT run (see the wiki-librarian agent at ~/.claude/agents/wiki-librarian.md and the schema at $MEMDIR/wiki-conventions.md; read both first). Do the LINT job on $MEMDIR: fix broken wikilinks and index drift mechanically; flag stale statuses (over 30 days), contradictions, and anything needing the user's decision with the standard banners plus a dated '## Lint' section appended to log.md. Never touch spend caps, prices, or standing rules. Finish with git add -A && git commit." >> "$LOG" 2>&1
