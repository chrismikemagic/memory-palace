---
name: wiki-conventions
description: THE SCHEMA - how this memory wiki is structured and maintained (Wikipedia-style); read before writing or restructuring any memory
metadata:
  type: reference
---

# Wiki conventions (the schema)

This memory folder is a wiki (Karpathy LLM-wiki model), maintained with Wikipedia's editorial philosophy: entity pages, dated verifiable claims, maintenance banners instead of silent decay, red links for pages worth writing. Raw sources (repos, docs, git history) stay immutable; this wiki holds compiled understanding; this page is the schema. The folder is an Obsidian vault and a git repo.

## Structure (Wikipedia mapping)

- **[[Home]]** is the Main Page: portals into every area plus maintenance pointers.
- **Entity pages** are the articles: one page per project/client/area. Hubs link to deep sub-pages only when a doc is genuinely load-on-demand.
- **Infobox**: each entity page opens with an at-a-glance bullet block of load-bearing facts (paths, URLs, prices, owners) before any prose.
- **Hatnotes** disambiguate: *This page is about X. For Y, see [[Z]].*
- **MEMORY.md** is the index (loaded every session; keep lean): one line per page, tiered, pointers only.
- **log.md** is Recent Changes: dated one-liners for ships/decisions/status flips (newest first) plus dated `## Lint` sections for open maintenance questions. Git history is the revision log.
- **[[costs]]** tracks everything paid for: subscriptions, domains, metered API keys, spend caps.
- Frontmatter on every page: `name` (slug = filename), `description` (one-liner, drives recall), `metadata.type` (user | feedback | project | reference).
- **Red links welcome**: a wikilink to a page that does not exist yet marks an article worth writing. Lint reviews them.

## Provenance and verification

- **Provenance tags** on consequential claims: `[Verified YYYY-MM-DD]` (directly observed that date), `[Reported]` (second-hand), `[Judgment]` (inference). Agents may act autonomously on Verified claims; Reported claims get checked before any state-changing action; Judgment claims are opinions.
- **Verify pointers**: load-bearing claims carry `(verify: <read-only command or location>)` showing how to prove them. Verify commands MUST be read-only. Lint samples these and re-dates or corrects claims from reality.
- **Expiries fire, don't wait**: anything written with a future expiry/renewal date also gets a calendar reminder at write time when calendar access exists; the weekly lint surfaces anything expiring within 30 days in its digest.

## Maintenance banners

Flag problems on the page instead of letting it rot; the lint pass adds and removes these:

> [!STALE as of YYYY-MM-DD] last verified DATE; likely changed since.
> [!DISPUTED] contradicts <page/claim>; needs the owner's ruling.
> [!ACTION-OWNER] blocked on the user: <what>.
> [!STUB] intentionally thin; expand as the entity grows.

A banner is removed only by verifying the fact (update and re-date it), never by deleting the flag.

## Ingest (new information arrives)

Applies to session learnings AND external source documents (articles, PDFs, transcripts; keep them in a sources folder, immutable, read but never edited). Valuable query answers (comparisons, analyses) get filed back as pages too; explorations compound like sources do.

1. Find the entity page that owns the fact (MEMORY.md, then links). Default to updating an existing page; a new page needs a genuinely new entity.
2. Operational detail (URLs, IDs, paths, caps, prices, rules) verbatim; narrative summarized.
3. Statuses are always dated: `Status (as of YYYY-MM-DD): ...`. Relative dates become absolute.
4. Standing rules go in the page's `## Standing rules` section, exact constraints preserved.
5. New subscription, domain, purchase, or metered key: log it on [[costs]] in the same edit.
6. Ships and decisions append a one-liner to log.md.
7. Refresh the page description/infobox and MEMORY.md hook if they went stale.
8. Big filing jobs: delegate to the wiki-librarian subagent.

## Query

Answer from wiki pages first; follow wikilinks instead of re-deriving. Durable new synthesis gets filed back.

## Lint (health check)

Weekly (scheduled) or on demand via wiki-librarian: broken wikilinks and index drift; orphan pages; statuses older than 30 days get banners and a log.md entry, never a silent rewrite; contradictions get DISPUTED banners on both pages; descriptions that no longer match content.

## WikiProjects (agent subdivision)

Page clusters can be owned by parallel agents: each owns a disjoint set of pages, links across boundaries by agreed slugs, communicates through the pages and log.md, and never edits MEMORY.md (the coordinator owns the index). The wiki is the shared blackboard.

Concurrent-write rules: partition by page; a live agent owns its assigned pages until it reports done. A fact touching another agent's page goes to log.md instead (append-only never conflicts) and gets folded in later. On a content conflict, the latest-dated claim wins; unresolvable conflicts get DISPUTED banners on both pages. Automated pipelines also write here: nightly git-log ingest and session-end ingest, when installed.

## Hard rules

- Never store secrets themselves, only their locations (e.g. Keychain entry names, env var names).
- Never store what a repo already records (code structure, git history).
- Deletions/merges: git commit before and after.
- Money rules (spend caps, prices) are sacred: changed only by the user's explicit instruction, never during maintenance.
