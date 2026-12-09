# The OpenSpec change: the reviewable artifact

The OpenSpec change is **the one artifact a reviewer needs**. It lives in the repository, is committed with the code, and must be understandable on its own: no reference to the local workspace, the conversation or the refinement file is needed to review it.

Format: [OpenSpec](https://github.com/Fission-AI/OpenSpec) (checked against v2.3.0). If the `openspec` CLI is approved and installed locally, run `openspec validate <change-id>` after each update; otherwise follow the format below by hand.

## When

Written **after the approach is chosen** (planning), so it reflects what will actually be built. It replaces a separate plan file. Updated whenever implementation or review changes the requirements, the design or the tasks.

## Change folder

`openspec/changes/<change-id>/`, where `<change-id>` is a short kebab-case name, prefixed with the ticket ID if the project wants it.

| File | Content | Sources |
|------|---------|---------|
| `proposal.md` | **Intent** (the why, in the requester's terms), **Scope** (in scope, out of scope), **Approach** (the chosen one, in a few lines), **Terms** (the domain terms the change relies on, defined in a line each), **Risk and controls** (scores, preset, disabled controls with reasons), **Open questions** (parked, with owner) | Ticket, refinement if any, local glossary, risk scoring |
| `specs/<capability>/spec.md` | Delta specs: `## ADDED`, `## MODIFIED` or `## REMOVED Requirements`; each requirement is one observable behavior with `SHALL`/`MUST`, with `#### Scenario:` blocks in GIVEN / WHEN / THEN, including edge and error cases | Acceptance criteria and decisions |
| `design.md` | **Approaches** (alternatives, trade-offs, which was picked, by whom, why), **Architecture decisions** (each with its reason, including any decision recorded as a local ADR), **Data flow** if useful, **Testing strategy** (which behavior is proven at which level), **Performance budgets** (if the gate is active), **Required proofs**, **File changes** | Approaches step, planning |
| `tasks.md` | Numbered implementation checklist in small verifiable steps, in order | Planning |
| `.openspec.yaml` | `schema:` as the project uses it; `skip_specs: true` when no behavior changes (most tasks); optional `x-` keys such as `x-ticket` | — |

## Self-sufficiency rules

- **Restate, don't point.** Every decision that shapes the change is written in the change itself, in its exact wording: numbers, limits, orderings and negative requirements ("must not ...") are copied word for word, never softened. Decision IDs (D-xx) may be cited for traceability, but the content must be there.
- **Trace to acceptance criteria.** Each requirement ends with a line `Traces: AC-xx`; every acceptance criterion maps to at least one requirement or is listed as out of scope.
- **Say who decided.** In `design.md`, a choice the developer handed over is marked *agent's call*.
- **Behavior in specs, the how in design.** No library, table or file names in requirements.
- **No sensitive data**: no secrets, personal data, customer-identifying details or internal hostnames.
- **No links to local files** outside the repository. The glossary and ADRs live in the local workspace, so the terms and decisions a reviewer needs are restated in the change itself.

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
