# OpenSpec change

The only workflow artifact in git (N-01), self-sufficient for review. Format: OpenSpec v2.3.0 `spec-driven` schema; validate with `openspec validate <id>` if the CLI is approved and installed. Example: `~/.claude/dev-workflow/templates/openspec-change/`.

Written in planning, after the approach is chosen; it is the plan (no other plan file). Updated when implementation or review changes requirements, design or tasks.

## Files (`openspec/changes/<change-id>/`)

| File | Sections |
|------|----------|
| `proposal.md` | `## Why` (intent, 50–1000 chars, validated), `## What Changes` (in/out of scope, chosen approach), `## Capabilities` (`### New Capabilities`, `### Modified Capabilities`; one delta spec each), `## Impact` (from the Impact Map: confirmed, potential, downstream), `## Terms`, `## Risk and controls` (scores, preset, disabled controls + reasons), `## Open questions` (owner) |
| `specs/<capability>/spec.md` | `## Purpose` (new capability only), `## ADDED/MODIFIED/REMOVED Requirements`; `### Requirement:` with SHALL/MUST, ≤500 chars, last line `Traces: AC-xx`; `#### Scenario:` with `- **GIVEN**/**WHEN**/**THEN**` bullets, edge and error cases |
| `design.md` | `## Context`, `## Goals / Non-Goals`, `## Approaches` (table, who picked, why), `## Decisions` (with reasons), `## Risks / Trade-offs`, `## Testing strategy` (level matrix, [test-strategy](test-strategy.md)), `## Performance budgets` (if active), `## Required proofs`, `## File changes` |
| `tasks.md` | TDD plan, below |
| `.openspec.yaml` | `schema: spec-driven`, `created:`, `skip_specs: true` if no behavior change, `x-ticket:` |

## Content rules

- Restate every decision word for word (numbers, limits, orderings, "must not"); D-xx may be cited, never replace the content.
- Every AC maps to a requirement or is listed out of scope.
- Mark choices the developer handed over as *agent's call*.
- Requirements state behavior; library, table and file names go in design.
- No sensitive data (N-05); no links to local files.

## `tasks.md`

```markdown
## 2. Discount applied (Traces: AC-02 · Scenario: Percentage code applied)

- [ ] 2.1 RED: add `discount.spec.js › applies 10%`; verify: fails because no discount is computed
- [ ] 2.2 GREEN: compute the discount, smallest change; verify: same test passes
- [ ] 2.3 REFACTOR: extract `applyDiscount`; verify: suite green
- [ ] 2.4 FUNC RED: add `cart-code.func.spec.js › 200 with discounted total`, WireMock promotions → 200; verify: fails with 404
- [ ] 2.5 GREEN: add `POST /cart/code`; verify: passes, no unmatched WireMock requests
```

- One group per behavior, dependency order; heading traces AC and scenario.
- RED names the test and the expected failure reason. Every task states its verification.
- Each group lands its own tests; a final group holds only cross-cutting checks (E2E, performance, mutation, Sonar).
- REFACTOR optional. Setup tasks (no RED/GREEN) in their own group first.
- BFF endpoint added/modified: `FUNC RED`/`GREEN` tasks after the unit tasks, covering the [test-strategy](test-strategy.md) minimum.
- Tick only once evidence is saved under the task number (N-12). No checkpoint commits.
- Edit `tasks.md` when the plan changes, with a one-line reason if not obvious.

| Case | Tasks |
|------|-------|
| `feature` | RED → GREEN → REFACTOR per behavior; decision matrix as one parameterized RED |
| `bug` | Group 1: reproducer from research (`RED: reproduce …; verify: fails with <symptom>`), then the fix |
| `task`, no behavior change | `PIN:` characterization tests passing on unmodified code first; then the change, same tests still pass |
| `--light` | RED and GREEN may share a line if the failing run is saved |

## By type and preset

| Type | Specs | Design focus |
|------|-------|--------------|
| `feature` | ADDED/MODIFIED | Approaches, decisions, testing, performance |
| `bug` | MODIFIED with a defect scenario if behavior was unspecified; else `skip_specs` and expected behavior in proposal | Root cause, symptom vs root fix |
| `task` | Usually `skip_specs`; proposal states what must not change | Migration strategy, non-regression |

| Preset | Depth |
|--------|-------|
| `--light` | Short proposal, changed requirements, tasks; `design.md` only if a decision was made |
| `--standard` | All files; two or three approaches |
| `--full` | All files in full: data flow, budgets, security, migration, rollback |

Plan approval active: the developer approves the change before implementation; later requirement or design changes go back to them first. Archive after merge per project practice.
