# Patches applied to vendored ECC components

Each deployed file differs from `upstream/` only as listed here.

| Deployed file | Change | Reason (audit finding) |
|---------------|--------|------------------------|
| `.claude/skills/search-first/SKILL.md` | **Rewritten.** Approved internal sources only, no installation, no public search, no external MCP servers | H2 |
| `.claude/agents/code-reviewer.md` | New "Workflow rules" section after the frontmatter, with the applicable rule IDs written out. Removed `Bash` from `tools`; context now comes from the diff supplied by the orchestrator | M2 |
| `.claude/agents/security-reviewer.md` | Removed the closing pointer to ECC's `security-review` skill, which is not installed. New "Workflow rules" section after the frontmatter, with the applicable rule IDs written out. Removed `Bash` from `tools`; removed `npm audit` and `npx eslint` instructions; analysis output is supplied by the orchestrator | M2 |
| `.claude/agents/tdd-guide.md` | Removed the "v1.8 Eval-Driven TDD Addendum" (model eval pass@k targets, not relevant to application TDD). Works from `tasks.md` groups and the project's own commands. New "Workflow rules" section after the frontmatter, with the applicable rule IDs written out. Coverage target 80% (description and body) replaced by the project quality gate (100% of new testable lines and conditions) | Handoff quality gate |
| `.claude/skills/tdd-workflow/SKILL.md` | **Rewritten (562 to about 90 lines) for a React webapp tested with Vitest and a Node.js BFF tested with Mocha.** Kept from upstream: the RED gate definition and the evidence report. Removed: the other runners (Jest, Bun, Yarn/pnpm matrix), generic and framework-specific examples (Supabase, Redis, OpenAI mocks), the 80% thresholds, the pre-commit hook suggestion (conflicts with rule N-06), the CI coverage upload to Codecov (external service, rule N-04), the `*.plan.md` handoff and ECC's package manager detector script. Added: per-stack commands, invalid-RED causes, Vitest and Mocha pitfalls, cross-stack ordering (BFF shape first). Plan is the OpenSpec change's `tasks.md`; no checkpoint commits; evidence report in the local workspace | Handoff quality gate |
| `.claude/skills/iterative-retrieval/SKILL.md` | None | |
| `.claude/agents/planner.md` | New "Workflow rules" section after the frontmatter, with the applicable rule IDs written out. Worked-example success criterion "80%+ coverage" replaced by the project coverage gate. New section "In this workflow": returns the OpenSpec change content (proposal, delta specs, design, `tasks.md` as the TDD plan) instead of its default plan template, which is kept for use outside the workflow | Handoff quality gate |

Unified diffs are in `patches/`. `search-first` has no diff: it is a full rewrite.

## Open points

- `planner` pins `model: opus` in its frontmatter; confirm it is available in the enterprise environment.
- Because the reviewers no longer have a shell, the orchestrator runs the approved analysis commands and passes their output in the prompt (see the development and QA phase reference).
- `planner` keeps its default plan template for use outside the workflow; its "In this workflow" section overrides it.
