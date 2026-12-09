# Changes to vendored Matt Pocock skills

| Deployed | From | Change | Why |
|----------|------|--------|-----|
| `.claude/skills/domain-modeling/` (`SKILL.md`, `GLOSSARY-FORMAT.md`, `ADR-FORMAT.md`) | `domain-modeling` | The skill description no longer invites writing a repository `GLOSSARY.md` and cites rule N-01. A note at the top of each file moves the glossary and ADRs to the local workspace (`~/.dev-workflow/<project>/domain/`); existing repository glossaries and ADRs are read only; superseded ADRs go to `history/` instead of being deleted. Diffs in `patches/` | Only the OpenSpec change is committed |
| `.claude/skills/refine/SKILL.md` | `grill-with-docs` = `grilling` + `domain-modeling` | New skill, written for this workflow (see below) | |
| — | `grill-with-docs/SKILL.md` | Not deployed: replaced by `refine` | Its one-line delegation is the most reported failure upstream |
| — | `grilling/SKILL.md` | Not deployed on its own: its method is embedded in `refine` | Same reason; and its fact-finding sub-agent had no tool or source restriction |

## What `refine` keeps from upstream

- The design tree, the frontier, whole-frontier rounds, numbered questions with recommended answers, "yes accepts", waiting between rounds.
- Facts are looked up by the agent; decisions belong to the user; done means an empty frontier with every fact looked up.
- The domain-modeling discipline: glossary conflicts, fuzzy terms, scenarios, code cross-checks, inline glossary updates, the three-gate ADR rule, lazy file creation.

## What `refine` changes

| Change | Reason |
|--------|--------|
| Self-contained: no delegation through the Skill tool | Upstream docs report the two dependencies often fail to load |
| Fact-finding agents are read-only (`Read`, `Grep`, `Glob`) and limited to approved internal sources | Confidentiality policy |
| Questions are tied to acceptance-criterion IDs | Traceability from ticket to tests |
| Every decision goes into a decision log, word for word, with where it lands | Upstream docs report most decisions are lost in the conversation and precise answers get softened |
| A paper-trail check before "done" | Upstream docs report file writes silently skipped inside orchestration layers |
| Parked questions with an owner | Allows finishing when only someone else can answer |
| Confirmation recorded in the run record; ticket update drafted, never posted | Human checkpoints of the workflow engine |
| No secrets or personal data in glossary or ADRs | Confidentiality policy |
| Depth scaled to the preset | Adaptive workflow |
| Opening play-back, why-first open question, play-back as you go, builder check | Taken from Superpowers' `brainstorming`; see `vendor/superpowers/PATCHES.md` |
