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

Retrieval systems re-derive understanding on every query and then throw it away. A wiki compiles understanding once and keeps it current. The LLM handles the tedium that kills human wikis (cross-references, contradictions, staleness), you get a knowledge base that compounds. Read Karpathy's original sketch [here](https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f).

## After setup

- New facts get filed into existing pages, not new files. Ships and decisions append to log.md (your Recent Changes).
- Say "have the librarian file this" or "run a wiki lint" in any session.
- Open the vault in Obsidian and browse your own operation like it's Wikipedia.

## Uninstall

Delete the symlink at `~/.claude/skills/memory-palace`, the agent at `~/.claude/agents/wiki-librarian.md`, and the scheduled lint job. Your memory stays as the wiki it became; restore the pre-wiki git tag if you want the old pile back.

## Credits

Built by [Chris Michael](https://chrismichael.site) with Claude. Inspired by Andrej Karpathy's LLM wiki gist and by how Wikipedia actually stays alive. If you build on this, a credit link back is appreciated.

MIT license.
