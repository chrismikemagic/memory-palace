---
name: memory-palace
description: Restructure Claude's memory into a personal wiki (entity pages, Obsidian vault, librarian agent, weekly lint) designed around the user's actual work. Use when the user asks to set up Memory Palace, build a memory wiki, or reorganize their AI memory.
---

# Memory Palace setup

You are about to restructure the user's Claude memory into a wiki they will rely on daily. Work in phases and get approval at the gate in Phase 2 before changing anything. The templates referenced below live in the `templates/` directory next to this file; read each template before using it.

Definitions used throughout:
- MEMORY_DIR: the user's Claude memory directory (the folder holding MEMORY.md for their user scope; find it under ~/.claude/projects/*/memory/ or ask). If none exists, this is a fresh install.
- The wiki lives IN MEMORY_DIR. Never move it elsewhere; Claude loads MEMORY.md from there every session.

## Phase 0: Discover

1. Detect the OS, whether MEMORY_DIR exists and how many files it holds, whether it is already a git repo, whether Obsidian is installed, and whether ~/.claude/CLAUDE.md exists.
2. Read MEMORY.md and skim file names and descriptions (frontmatter one-liners) if memory exists. Do NOT read every file yet.
3. Look at how their work is laid out: project directories they mention in CLAUDE.md, ~/Projects or equivalent, recent repo names. You are learning what they work on, not auditing code.

## Phase 1: Interview

Use AskUserQuestion. Keep it to two rounds maximum. Learn:
- What they actually work on: the 3 to 8 areas that matter (products, clients, research, content, life admin). Offer guesses from Phase 0 as options so they can confirm instead of type.
- How they naturally divide it: by project, by client, by role, by timeline. This decides the portal structure; do not impose someone else's taxonomy.
- What is active right now versus dormant.
- Whether they want Obsidian set up (default yes if installed or installable).
- Whether they want the weekly lint job (default yes).

## Phase 2: Propose (approval gate)

Present the plan as a short tree: the portal categories, the entity pages under each, which existing memory files fold into which page, and which stay as deep references (keep a file separate only if it is a dense load-on-demand reference, roughly over 6KB, or a doctrine loaded by name). Include the standard meta pages: Home, wiki-conventions, log, costs, plus MEMORY.md as the tiered index and ARCHIVE.md if they have shipped one-offs. Ask for approval or edits. Do not proceed without a yes.

## Phase 3: Protect

1. Copy MEMORY_DIR to a sibling backup folder named memory-backup-YYYY-MM-DD.
2. `git init` in MEMORY_DIR (if new), commit everything, tag it `pre-wiki`.
3. Add a .gitignore for .obsidian/workspace.json and .obsidian/workspace-mobile.json.

## Phase 4: Build

Fresh install (little or no existing memory): create each entity page from the interview as a stub with frontmatter, an infobox block of known facts, and a `> [!STUB]` banner. Skip to step 3.

Existing memory (the common case):
1. Partition every memory file into the approved clusters. Every file must be assigned exactly once; verify the count.
2. Fan out one background agent per cluster (Agent tool, parallel). Build each prompt from `templates/cluster-agent-prompt.md`, filling in the file list, target pages, and cross-cluster slug list. The non-negotiable rules baked into that template: read everything before writing, zero loss of operational facts, date every status, standing rules preserved exactly, fold then delete sources, never touch the index or other clusters' files, return index lines plus deletions plus lint findings.
3. While agents run, write the meta pages from templates, personalized to their portal structure: wiki-conventions.md, Home.md, log.md (seed with any recent ships you know of), costs.md (have a dedicated agent sweep the finished pages for subscriptions, domains, API keys, spend caps, one-time purchases; recurring costs in a table).
4. When agents finish: run a link check (every `[[slug]]` resolves to a file; repoint links that targeted deleted files; deliberate red links to not-yet-written pages are allowed), rebuild MEMORY.md as a tiered index (Active projects, How to work, Deep references, Meta; one line per page, pointers only), update ARCHIVE.md to point at absorbing pages, and surface every lint finding the agents returned in a dated `## Lint` section of log.md.
5. Commit.

## Phase 5: Maintain

1. Install the librarian: copy `templates/wiki-librarian.md` to ~/.claude/agents/wiki-librarian.md, adjusting MEMORY_DIR inside it.
2. Schedule the weekly lint if approved, using `templates/wiki-lint.sh` (adjust paths):
   - macOS: LaunchAgent from `templates/launchagent.plist` in ~/Library/LaunchAgents, load with launchctl.
   - Linux: crontab entry, weekly.
   - Windows: schtasks weekly task running the script via the shell Claude Code uses.
   The script runs `claude -p` headlessly with the lint instructions; warn the user it uses their Claude usage. Use scoped flags (--permission-mode acceptEdits plus an --allowedTools list), never a blanket permissions bypass; every headless script must export CLAUDE_WIKI_HEADLESS=1 so the session-end hook cannot recurse.
3. Trust upgrades (offer each; they are what make the wiki safe for autonomous agents):
   - Nightly git-log ingest: `templates/wiki-ingest-gitlog.sh` scheduled daily, filling the repo globs for where their code lives. Git history is ground truth, so this closes the "work happened outside a session" blind spot.
   - Session-end auto-filing: `templates/wiki-session-ingest.sh` plus a SessionEnd hook in ~/.claude/settings.json (wiring shown at the top of the script). Warn about usage cost; the guards (size threshold, 30-minute cooldown, recursion env var) must stay.
   - Verification seeding: run an agent over the finished entity pages adding read-only `(verify: ...)` pointers and provenance tags ([Verified date]/[Reported]/[Judgment]) to the most load-bearing claims, per the conventions.
   - Expiry reminders: if a calendar tool is connected, create events a few days before any recorded token/domain/membership expiry.
   - Digest delivery: ask where they want the weekly 3-item lint digest (OS notification is the default in the script; offer their messaging channel if one is connected).

## Phase 6: Obsidian

1. If Obsidian is not installed and they want it, install it for them using the OS's package manager (per-OS commands and fallbacks in `references/obsidian-setup.md`). Only fall back to pointing them at obsidian.md/download if no package manager is available.
2. Create a visible symlink to MEMORY_DIR (e.g. ~/Memory Palace) per `references/obsidian-setup.md`; Obsidian refuses vaults inside hidden folders like ~/.claude, so the symlink is mandatory, not cosmetic. Register the SYMLINK path as the vault. Try the obsidian:// URI first. If Obsidian has no vault registry yet (fresh install, no obsidian.json in its app data folder), quit Obsidian, write the registry entry directly per `references/obsidian-setup.md`, and relaunch. Verify by checking .obsidian/workspace.json appears in MEMORY_DIR; a registry entry alone proves nothing.
3. Seed .obsidian/app.json and graph.json minimally (templates show the values). Tell them about the possible first-open trust prompt.

## Phase 7: Hand over

Final message: what changed (file counts before and after), the portal map, where the backup and pre-wiki tag are, the lint findings that need their decision (this list is often the most valuable output; do not bury it), and the three habits that keep the wiki alive: file into existing pages, date every status, let the weekly lint run.

## Ongoing use (when invoked after setup)

If the wiki already exists and the user invokes this skill with an argument like `lint` or `ingest <topic>`, delegate to the wiki-librarian agent instead of re-running setup.
