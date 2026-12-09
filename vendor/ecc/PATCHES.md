# Patches applied to vendored ECC components

Each deployed file differs from `upstream/` only as listed here.

| Deployed file | Change | Reason (audit finding) |
|---------------|--------|------------------------|
| `.claude/skills/search-first/SKILL.md` | **Rewritten.** Approved internal sources only, no installation, no public search, no external MCP servers | H2 |
| `.claude/agents/code-reviewer.md` | New "Workflow rules" section after the frontmatter, with the applicable rule IDs written out. Removed `Bash` from `tools`; context now comes from the diff supplied by the orchestrator | M2 |
| `.claude/agents/security-reviewer.md` | New "Workflow rules" section after the frontmatter, with the applicable rule IDs written out. Removed `Bash` from `tools`; removed `npm audit` and `npx eslint` instructions; analysis output is supplied by the orchestrator | M2 |
| `.claude/agents/tdd-guide.md` | New "Workflow rules" section after the frontmatter, with the applicable rule IDs written out. Coverage target 80% (description and body) replaced by the project quality gate (100% of new testable lines and conditions) | Handoff quality gate |
| `.claude/skills/tdd-workflow/SKILL.md` | Step 0 no longer runs ECC's `setup-package-manager.js` detector (no upstream code is executed); the package manager is read from `package.json`, the lockfile and CI configuration. The plan is the OpenSpec change's `tasks.md`; Git checkpoint commits replaced by ticking tasks once their evidence is saved, evidence keyed by task number and shared through the merge request evidence pack. Evidence report stored in the local workspace (`proofs/tdd/`) instead of the repository. Same coverage change in the description and three prose places. The sample coverage configuration (80% thresholds) is left as an illustration; the real gate is the Sonar new-code gate | Handoff quality gate |
| `.claude/skills/iterative-retrieval/SKILL.md` | None | |
| `.claude/agents/planner.md` | New "Workflow rules" section after the frontmatter, with the applicable rule IDs written out. Worked-example success criterion "80%+ coverage" replaced by the project coverage gate. New section "In this workflow": returns the OpenSpec change content (proposal, delta specs, design, `tasks.md` as the TDD plan) instead of its default plan template, which is kept for use outside the workflow | Handoff quality gate |

Unified diffs are in `patches/`. `search-first` has no diff: it is a full rewrite.

## Open points

- `planner` pins `model: opus` in its frontmatter; confirm it is available in the enterprise environment.
- Because the reviewers no longer have a shell, the orchestrator runs the approved analysis commands and passes their output in the prompt (see the development and QA phase reference).
- `planner` keeps its default plan template for use outside the workflow; its "In this workflow" section overrides it.
