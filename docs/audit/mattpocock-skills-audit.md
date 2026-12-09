# Matt Pocock skills: static audit of `grill-with-docs`

Static review of the files behind `grill-with-docs`. Nothing was executed: the repository was cloned shallow, with git hooks disabled, outside this project.

| Item | Value |
|------|-------|
| Repository | `github.com/mattpocock/skills` |
| Commit | `1fffdf0c54d934d4cde43044cdf7477ec5284dfd` (2026-12-09) |
| Package version | `1.3.2` |
| License | MIT |

## Files read in full

- `skills/engineering/grill-with-docs/SKILL.md` (one line: calls the Skill tool for `grilling` and `domain-modeling`)
- `skills/productivity/grilling/SKILL.md`
- `skills/engineering/domain-modeling/SKILL.md`, `GLOSSARY-FORMAT.md`, `ADR-FORMAT.md`
- `docs/engineering/grill-with-docs.md` (first part: usage and known issues)

The `agents/openai.yaml` files are interface metadata for another harness and are not used.

## Findings

- **No tools, network or installation.** The skills are instructions only. They declare no tools, contain no commands and fetch nothing. The only URLs are explanatory links, which the agent is not told to open.
- **Unrestricted fact-finding (medium).** `grilling` tells the agent to "dispatch a sub-agent with a fresh context window" to find facts, without limiting its tools or sources. Under our policy that agent must be read-only and limited to approved internal sources. *Fixed in `refine`.*
- **Writes to the repository (low).** `domain-modeling` creates and edits `GLOSSARY.md`, `GLOSSARY-MAP.md` and `docs/adr/`, and may delete superseded ADRs. These are project documentation files, written in the open and reviewable in the diff. Add a rule against secrets and personal data. *Fixed in `refine`.*
- **Known reliability issues (from the upstream docs).** The one-line delegation often fails to load its two dependencies; file writes are reported to be silently skipped when the skill runs inside another orchestration layer; most decisions are not recorded anywhere and precise answers get softened later. *Addressed in `refine`: self-contained, decision log, paper-trail check.*
- **Repository tooling.** `package.json` has no runtime dependencies and only release scripts (changesets, frontmatter check). None of it is needed or used.

## Not covered

The other skills in the repository, the scripts, and dynamic behavior.

## Decision

Retain the method. Deploy `domain-modeling` unchanged and replace `grill-with-docs` with the adapted, self-contained `refine` skill. See `vendor/mattpocock/`.
