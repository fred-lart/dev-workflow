# Patches applied to vendored ECC components

Each deployed file differs from `upstream/` only as listed here. All deployed files were condensed for AI readers: imperative style, one source per topic, examples and narrative removed.

| Deployed file | Change | Reason (audit finding) |
|---------------|--------|------------------------|
| `.claude/skills/search-first/SKILL.md` | **Rewritten.** Approved internal sources only, no installation, no public search, no external MCP servers. Absorbs ECC's `iterative-retrieval` as a "repository first, up to three cycles" search loop | H2 |
| `.claude/agents/code-reviewer.md` | **Condensed rewrite** (about 330 words). Kept: severity levels, the >80% confidence filter, the review checklist, the verdict block. Added: a rules list, React/Vitest and Node/Mocha checks, block on any CRITICAL or HIGH (N-16). Removed `Bash` from `tools`; context comes from the diff supplied by the orchestrator | M2 |
| `.claude/agents/security-reviewer.md` | **Condensed rewrite** (about 290 words). Kept: OWASP checklist, the >80% confidence filter, severity levels. Removed: `Bash` from `tools`, `npm audit` and `npx eslint` instructions (analysis output is supplied by the orchestrator), the pointer to ECC's `security-review` skill (not installed) | M2 |
| `.claude/agents/tdd-guide.md` | **Condensed rewrite** (about 310 words). Kept: RED, GREEN, refactor; edge-case list. Removed: the "v1.8 Eval-Driven TDD Addendum", the 80% coverage target (replaced by the project quality gate). Works from `tasks.md`, including FUNC (WireMock) tasks | Handoff quality gate |
| `.claude/agents/planner.md` | **Condensed rewrite** (about 300 words). Returns the OpenSpec change content (proposal, delta specs, design, `tasks.md` as the TDD plan with FUNC RED/GREEN tasks). ECC's default plan template and worked example removed | Handoff quality gate |
| `.claude/skills/tdd-workflow/SKILL.md` | **Rewritten** (562 lines to about 525 words) for a React webapp tested with Vitest and a Node.js BFF tested with Mocha, with WireMock functional tests. Kept from upstream: the RED gate definition and the evidence report. Removed: other runners, generic and framework examples, 80% thresholds, the pre-commit hook suggestion (rule N-06), the Codecov upload (rule N-04), the `*.plan.md` handoff, ECC's package manager detector | Handoff quality gate |
| — (`skills/iterative-retrieval/`) | **Not deployed.** Merged into `search-first` | One source per topic |

Unified diffs are in `patches/`. `search-first` has no diff: it is a full rewrite.

## Open points

- `planner` pins `model: opus` in its frontmatter; confirm it is available in the enterprise environment.
- Because the reviewers have no shell, the orchestrator runs the approved analysis commands and passes their output in the prompt (see `references/development-qa.md`).
