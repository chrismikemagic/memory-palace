# Memory Palace

Turn your AI's memory into a personal wiki it actually maintains.

Claude Code remembers things about you in a pile of little note files. That pile grows, goes stale, and contradicts itself. Memory Palace restructures it the way Andrej Karpathy described an LLM wiki, and the way Wikipedia stays alive: fewer, richer pages about the things you actually work on, cross-linked, dated, flagged when stale, and swept by a librarian agent on a schedule.

You also get it as a real wiki you can browse: the memory folder becomes an Obsidian vault with a Main Page, portals into your work, and a graph view of everything your AI knows about you.

## What you get

- **Entity pages instead of note confetti.** One page per project, client, or area of your life, designed around how YOU organize your work. The setup interviews you and scans what you already have before it builds anything.
- **A Main Page (Home.md)** with portals into every area, Wikipedia style.
- **Dated claims and maintenance banners.** Statuses say "as of" a date. Stale or disputed facts get flagged on the page instead of silently rotting.
- **A costs page.** Every subscription, domain, API key, and spend cap your AI knows about, in one table. Recurring costs stop hiding in scattered notes.
- **A librarian agent.** Any Claude session can delegate filing new facts or a health sweep to it by name.
- **A weekly lint job** that checks links, flags stale statuses, and commits the result (macOS launchd, Linux cron, or Windows Task Scheduler).
- **Git history and a full backup** before a single file is touched. Undo is one command.
- **Built for trusting agents with it.** Claims carry provenance tags ([Verified date] / [Reported] / [Judgment]) and read-only verify pointers, so the weekly lint can check the wiki against reality instead of just against itself. Optional upgrades: a nightly job that diffs your repos' git history against the wiki (git is ground truth for what shipped), a session-end hook that auto-files durable facts from big sessions, and calendar reminders created for anything with an expiry date.
- **Obsidian, wired up.** The folder registers as a vault and opens with your new Home page.

## Install

Requires [Claude Code](https://claude.com/claude-code). Obsidian is optional but recommended.

```bash
git clone https://github.com/chrismikemagic/memory-palace.git
cd memory-palace && ./install.sh
```

Then in any Claude Code session:

```
/memory-palace
```

Claude takes it from there: it looks at your existing memory and projects, asks a few questions about how you think about your work, proposes a structure, and only builds after you approve it.

Already have a big memory pile? The setup fans out parallel agents to consolidate it with zero-loss rules (every URL, ID, price, and rule preserved, every status dated). Starting fresh? It creates stub pages for your active work and the wiki grows as you use Claude.

## The idea

Retrieval systems re-derive understanding on every query and then throw it away. A wiki compiles understanding once and keeps it current. Humans abandon wikis because the maintenance burden grows faster than the value; the LLM handles that tedium (cross-references, contradictions, staleness) at near zero cost, so the knowledge base compounds instead of decaying. Your job is curating sources, asking good questions, and thinking about what it means. The LLM's job is everything else.

Karpathy's framing for the day-to-day: Obsidian is the IDE, the LLM is the programmer, the wiki is the codebase. You browse the graph and follow links on one screen while Claude edits pages on the other. The lineage runs back to Vannevar Bush's Memex (1945): a private, curated knowledge store where the connections between documents matter as much as the documents. The part Bush could not solve was who does the maintenance. Now something does. Read Karpathy's original sketch [here](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f).

## Feed it sources, not just memories

Your Claude memory is only the starting corpus. The pattern really pays off when you feed the wiki external material:

- Keep a `sources/` folder next to the wiki (or anywhere): articles, papers, PDFs, meeting transcripts, screenshots. Sources are immutable; the LLM reads them, never edits them.
- Drop one in and say "ingest this." Claude summarizes it, updates every entity page it touches (a single source can touch 10 to 15 pages), links it, and logs it. Ingest one at a time and stay involved, or batch a pile with less supervision. Whatever rhythm you settle into, have Claude write it into wiki-conventions.md so future sessions follow it.
- The Obsidian Web Clipper extension turns any web article into markdown in one click, which makes collecting sources nearly free.
- File good answers back in. When you ask a question and the synthesis is valuable (a comparison, an analysis, a connection you had not seen), tell Claude to save it as a page. Your explorations compound the same way sources do. Answers do not have to be prose either: comparison tables, charts, even slide decks (Marp renders markdown decks, and Obsidian has a plugin for it).
- Lint does more than hygiene: ask it what is missing. It is good at spotting concepts that deserve their own page, data gaps a web search could fill, and the next questions worth asking.

## Other wikis to run

The same setup works for any knowledge that accumulates, not just your projects:

- **Personal**: goals, health, journal entries, podcast notes, a structured picture of yourself over time
- **Research**: weeks or months deep on one topic, with an evolving thesis page
- **Reading companion**: file each chapter as you go; pages for characters, themes, threads. Fan wikis like Tolkien Gateway took a community years; you get one as a byproduct of reading
- **Team**: an internal wiki fed by Slack threads, meeting transcripts, and customer calls, with humans reviewing updates
- **Everything else**: competitive analysis, due diligence, trip planning, course notes, hobby deep-dives

Run a second vault for these, or portals in the same one. The conventions do not care.

## Power-ups as it grows

- **Graph view** is the best way to see the shape of what your AI knows: hubs, clusters, orphans.
- **Dataview** (Obsidian plugin) runs queries over page frontmatter. Memory Palace pages already carry structured frontmatter, so dynamic tables of, say, every ACTIVE project or every UNKNOWN cost are one query away.
- **Parseable log**: log.md entries start with a consistent dated prefix, so `grep "^- 2026" log.md | head -5` gives you recent history from any shell.
- **Search at scale**: the tiered index is enough for hundreds of pages. Past that, point a local markdown search engine like [qmd](https://github.com/tobi/qmd) (hybrid BM25/vector, CLI and MCP) at the folder and Claude gets proper search as a native tool.
- **Images**: set Obsidian's attachment folder to a fixed path and download article images locally, so pages reference files that never break.

## After setup

- New facts get filed into existing pages, not new files. Ships and decisions append to log.md (your Recent Changes).
- Say "have the librarian file this" or "run a wiki lint" in any session.
- Open the vault in Obsidian and browse your own operation like it's Wikipedia.

## Uninstall

Delete the symlink at `~/.claude/skills/memory-palace`, the agent at `~/.claude/agents/wiki-librarian.md`, and the scheduled lint job. Your memory stays as the wiki it became; restore the pre-wiki git tag if you want the old pile back.

## Credits

Built by [Chris Michael](https://chrismichael.site) with Claude. Inspired by Andrej Karpathy's LLM wiki gist and by how Wikipedia actually stays alive. If you build on this, a credit link back is appreciated.

MIT license.

## Part of Claude Toolkit

This is one of a few open tools I built to make Claude Code run better. See the full set at [claude-toolkit](https://github.com/chrismikemagic/claude-toolkit).
