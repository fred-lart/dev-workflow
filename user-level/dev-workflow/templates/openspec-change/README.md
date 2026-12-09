# Example OpenSpec change

A complete, made-up example of the one workflow artifact committed to a project: `openspec/changes/<change-id>/`. It follows OpenSpec v2.3.0's `spec-driven` schema (the `## Why` and `## What Changes` headers and the requirement and scenario formats are what `openspec validate` checks) plus the workflow's own sections (see `.claude/skills/workflow-engine/references/openspec.md`).

This `README.md` is not part of a change; do not copy it. The example has not been run through `openspec validate`: the CLI is not installed here (pending approval).

| File | Shows |
|------|-------|
| `.openspec.yaml` | Schema and ticket key |
| `proposal.md` | Why, what changes, capabilities, impact, terms, risk and controls, open questions |
| `specs/checkout-discounts/spec.md` | A new capability with `Purpose`, requirements tracing acceptance criteria, GIVEN / WHEN / THEN scenarios |
| `design.md` | Context, approaches with the developer's choice, decisions, the test level matrix with WireMock stubs, proofs, file changes |
| `tasks.md` | The TDD plan: one group per behavior, RED / GREEN / REFACTOR tasks and BFF functional tasks with WireMock, each with its verification |
