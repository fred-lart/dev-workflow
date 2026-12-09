# The OpenSpec change: the reviewable artifact

The OpenSpec change is **the one artifact a reviewer needs**. It lives in the repository, is committed with the code, and must be understandable on its own: no reference to the local workspace, the conversation or the refinement file is needed to review it.

Format: [OpenSpec](https://github.com/Fission-AI/OpenSpec) (checked against v2.3.0 and its `spec-driven` schema; the section names below are the ones its validator and templates expect). A complete example is installed in `~/.claude/dev-workflow/templates/openspec-change/`. If the `openspec` CLI is approved and installed locally, run `openspec validate <change-id>` after each update; otherwise follow the format below by hand.

## When

Written **after the approach is chosen** (planning), so it reflects what will actually be built. It replaces a separate plan file. Updated whenever implementation or review changes the requirements, the design or the tasks.

## Change folder

`openspec/changes/<change-id>/`, where `<change-id>` is a short kebab-case name, prefixed with the ticket ID if the project wants it.

| File | Content | Sources |
|------|---------|---------|
| `proposal.md` | `## Why`: the intent, in the requester's terms (50 to 1,000 characters, checked by `openspec validate`). `## What Changes`: in scope, out of scope, and the chosen approach in a few lines. `## Capabilities`: `### New Capabilities` and `### Modified Capabilities`, one delta spec per entry (empty when `skip_specs: true`). `## Impact`: affected code, APIs, services and dependencies, summarized from the Impact Map. Then the workflow's own sections: `## Terms` (the domain terms the change relies on, a line each), `## Risk and controls` (scores, preset, disabled controls with reasons), `## Open questions` (parked, with owner) | Ticket, refinement if any, Impact Map, local glossary, risk scoring |
| `specs/<capability>/spec.md` | Delta specs: `## ADDED`, `## MODIFIED` or `## REMOVED Requirements` (a new capability starts with `## Purpose`). Each `### Requirement:` is one observable behavior with `SHALL`/`MUST`, a description of at most 500 characters ending with `Traces: AC-xx`, and `#### Scenario:` blocks written as `- **GIVEN**` / `- **WHEN**` / `- **THEN**` bullets, including edge and error cases | Acceptance criteria and decisions |
| `design.md` | `## Context` (current state and constraints), `## Goals / Non-Goals`, `## Approaches` (alternatives, trade-offs, which was picked, by whom, why), `## Decisions` (each with its reason, including any decision recorded as a local ADR), `## Risks / Trade-offs`, `## Testing strategy` (the level matrix: each scenario's test level and, for BFF functional tests, the WireMock stubs; see [test-strategy](test-strategy.md)), `## Performance budgets` (if the gate is active), `## Required proofs`, `## File changes`. Data flow if useful | Approaches step, planning |
| `tasks.md` | The TDD plan: one group per behavior, each written as RED, GREEN and REFACTOR tasks with how each is verified (see below) | Planning |
| `.openspec.yaml` | `schema:` as the project uses it; `skip_specs: true` when no behavior changes (most tasks); optional `x-` keys such as `x-ticket` | — |

## Self-sufficiency rules

- **Restate, don't point.** Every decision that shapes the change is written in the change itself, in its exact wording: numbers, limits, orderings and negative requirements ("must not ...") are copied word for word, never softened. Decision IDs (D-xx) may be cited for traceability, but the content must be there.
- **Trace to acceptance criteria.** Each requirement ends with a line `Traces: AC-xx`; every acceptance criterion maps to at least one requirement or is listed as out of scope.
- **Say who decided.** In `design.md`, a choice the developer handed over is marked *agent's call*.
- **Behavior in specs, the how in design.** No library, table or file names in requirements.
- **No sensitive data**: no secrets, personal data, customer-identifying details or internal hostnames.
- **No links to local files** outside the repository. The glossary and ADRs live in the local workspace, so the terms and decisions a reviewer needs are restated in the change itself.

## `tasks.md`: the TDD plan

The tasks are the test-driven order of work. Reviewers see which test comes first for each behavior and why it should fail; the developer approves that order with the rest of the change, before any code is written.

```markdown
## 2. Discount applied at checkout (Traces: AC-02 · Scenario: Valid code reduces total)

- [ ] 2.1 RED: add `cart.test.ts › applies a 10% code`; verify: fails because the total is unchanged
- [ ] 2.2 GREEN: apply the discount in `CartTotals`, smallest change; verify: the same test passes
- [ ] 2.3 REFACTOR: extract `applyDiscount`; verify: suite green, Sonar gate met on new code
```

Rules:

- **One group per behavior**, in dependency order. The heading traces the acceptance criterion and, when there are specs, the scenario it proves.
- **RED names the test and the expected failure reason**, so a failure for another reason (a typo, a missing import) is visibly not the planned RED.
- **Every task states its verification** in its own line, as OpenSpec requires. A group lands its own tests; there is no final "write tests" group. A last group may hold integration checks only (E2E journeys, performance gate, mutation testing).
- **REFACTOR is optional**: leave it out when nothing needs restructuring.
- **Setup tasks** (scaffolding, configuration, a dependency approved by the developer) carry no RED/GREEN and go in their own group before the behaviors that need them.
- **Tick a box only once its evidence is saved** in the local workspace (`proofs/tdd/`), filed under the task number (`2.1 RED`). A ticked box is a claim; the saved output is the proof, and it reaches reviewers through the [evidence pack](evidence-pack.md).
- **No checkpoint commits.** Progress lives in the ticked boxes, not in intermediate RED/GREEN/REFACTOR commits. Commits follow the project's usual practice.
- **Plan changes are visible.** A task added, split or dropped during implementation is edited in `tasks.md`, with a one-line reason under it when the change is not obvious.

| Situation | Tasks |
|-----------|-------|
| `feature` | RED → GREEN → REFACTOR per behavior; business decision matrix as one parameterized RED; for a BFF endpoint, `FUNC RED` / `GREEN` tasks with WireMock after the unit tasks ([test-strategy](test-strategy.md)) |
| `bug` | Group 1 is the reproducer written during research: `RED: reproduce <defect>; verify: fails with <observed symptom>`, then the fix as GREEN |
| `task` with no behavior change | **Characterization first**: `PIN: add tests that capture current behavior of <area>; verify: pass on the unmodified code`, then the change, verified by the same tests still passing |
| `--light` | RED and GREEN may share one line (`2.1 RED → GREEN: ...`), as long as the failing run is still saved |

## By type of work

| Type | Specs | Design | Tasks |
|------|-------|--------|-------|
| `feature` | ADDED or MODIFIED requirements | Approaches, decisions, testing, performance if active | Yes |
| `bug` | MODIFIED requirement with a scenario for the defect if the behavior was not specified; otherwise `skip_specs: true` and the expected behavior stated in the proposal | Root cause, approaches (symptom vs root fix), chosen fix | Yes |
| `task` | Usually `skip_specs: true`; the proposal states what must not change | Approaches (migration strategy), decisions, non-regression strategy | Yes |

## By preset

| Preset | Depth |
|--------|-------|
| `--light` | Lite: short proposal, the requirements that change, tasks; `design.md` only if a decision was made |
| `--standard` | All files; approaches with two or three alternatives |
| `--full` | All files in full; data flow, performance budgets, security notes, migration and rollback |

## Approval

When plan approval is active, the developer approves the OpenSpec change before implementation starts. A later change to requirements or design goes back to the developer and is reflected in the change before the code follows.

## Archive

Archiving the change into the main specs follows the project's OpenSpec practice, after merge.
