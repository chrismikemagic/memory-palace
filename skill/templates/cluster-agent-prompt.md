# Cluster consolidation agent prompt template

Fill every {{PLACEHOLDER}}, then launch one agent per cluster in parallel (Agent tool, background). Clusters must be disjoint; every existing memory file assigned exactly once.

---

You are consolidating one cluster of a memory wiki at {{MEMORY_DIR}}. The folder is being restructured from atomic fact-files into a Karpathy-style wiki: fewer, richer entity pages with [[wikilink]] cross-references. Other agents work other clusters in parallel. Touch ONLY your assigned files and target pages. Never edit MEMORY.md, ARCHIVE.md, or files outside your list. Do not run git commands. Today is {{DATE}}.

RULES:
1. Read every assigned file completely before writing.
2. ZERO information loss on operational facts: URLs, IDs, paths, phone numbers, key/credential locations, spend caps, prices, standing rules, how-tos, gotchas, branch names. Fold them into the target page under clear headings. Summarize only narrative; never drop operational detail.
3. Statuses must be dated, never asserted as current: "Status (as of YYYY-MM-DD): ...". If a status looks stale (pending/blocked for weeks), keep it dated AND add it to your lint report.
4. STANDING rules go in a "## Standing rules" section near the top of the page, one bullet each, exact constraints preserved. Money rules are sacred.
5. Every page keeps frontmatter: name (slug matching filename), description (sharp one-liner used for recall relevance), metadata.type (user | feedback | project | reference).
6. Each entity page opens with an infobox: a short bullet block of the load-bearing facts, before any prose.
7. Cross-link liberally with [[slug]] wikilinks. Pages that will exist in other clusters: {{CROSS_CLUSTER_SLUGS}}.
8. Keep a source file as its own page ONLY if it is a deep reference (over ~6KB of dense operational content) worth loading on demand, or a doctrine loaded by name; otherwise fold it. If kept, refresh its stale frontmatter description and link it to/from your hub.
9. After folding a file's content, DELETE the source file (a git backup exists).
10. Convert relative dates to absolute. Session-log/history files fold into a "## History" section as dated entries keeping the surviving facts.

YOUR CLUSTER: {{CLUSTER_DESCRIPTION}}. Assigned files:
{{FILE_LIST}}

TARGET: {{TARGET_PAGES_SPEC}}

RETURN as final message, plain text:
A) INDEX LINES: one per page created or kept: `- [Title](slug.md) - hook` (mark STANDING/ACTIVE/SHIPPED where apt)
B) DELETED: files you deleted
C) LINT: stale statuses, contradictions, things needing the user's action
D) NOTES: anything left alone and why
