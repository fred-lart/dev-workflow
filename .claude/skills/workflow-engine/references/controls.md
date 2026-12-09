# Controls

*Proposal, to be calibrated on real tasks.*

## Resolution rule

**Active controls = preset baseline + controls triggered by the risk score − controls the developer explicitly turns off.**

- With no preset given, the orchestrator proposes one from the score.
- Turning a control off needs the developer's explicit agreement and a reason, recorded in the run record and shown in the merge request (N-14).
- Controls marked *always* cannot be turned off.

## Control catalogue

| Control | Triggered when | Preset baseline |
|---------|----------------|-----------------|
| Sonar gate on new code (lines, conditions) | *Always* | all |
| Independent code review | *Always* | all |
| Acceptance validation with evidence | *Always* (scaled to the type) | all |
| Root-cause diagnosis | *Always* for `bug` | all |
| Characterization tests before changing | `task` on code with insufficient coverage | all |
| Ticket refinement (`refine`, Grill with Docs method) | **Opt-in.** Offered when uncertainty ≥ 2, or when a bug's expected behavior or a task's scope is unclear; runs only if the developer wants it, or when asked with `--refine` or `/refine` | none: never forced by a preset |
| OpenSpec change (the reviewable artifact) | *Always*, scaled: lite for light, full for standard and full | all |
| Living Specification page *(pending implementation)* | OpenSpec specification is active | full |
| Impact Map | Scope ≥ 2 | standard, full |
| Test pyramid ([test-strategy](test-strategy.md)): each check at the lowest level; level matrix in `design.md` | *Always* | all |
| BFF functional tests with WireMock (happy path, downstream calls, downstream failures, input validation) | *Always* when a BFF endpoint is added or modified | all |
| Business decision matrix and parameterized tests | Business impact ≥ 2 | standard, full |
| Mutation testing, scoped to the change | Business impact ≥ 2 | full |
| Security review | Authentication, authorization, personal data, user input, secrets, new dependency | full |
| Performance regression gate | The change touches an API, an SQL query or rendering | full |
| Approach selection (developer picks) | More than one sensible way to build it | standard, full; light only if alternatives differ in risk |
| Plan approval | Reversibility ≥ 2 or business impact ≥ 2 | standard, full |
| Full merge request dossier | Comprehensive preset, or four or more optional controls active | full |

## Presets

| Preset | Meaning |
|--------|---------|
| `--light` | *Always* controls only; the plan is stated, not approved, unless the risk triggers approval |
| `--standard` | Adds plan approval, Impact Map, decision matrix, full OpenSpec change |
| `--full` | Every control |

## Phase matrix

What each phase does by type of work. *Scaled* means the phase runs with only its active controls.

| Phase | `feature` | `bug` | `task` |
|-------|-----------|-------|--------|
| 1. Research | Criteria, Impact Map; refinement if the developer wants it | Reproduce, diagnose, failing test | Frame scope, non-regression risks, coverage check |
| 2. Planning | Approaches, then the OpenSpec change | Fix approaches (symptom vs root cause), OpenSpec change | Migration approaches, OpenSpec change (`skip_specs` if behavior is unchanged) |
| 3. Development and QA | TDD, gates, reviews | TDD from the failing test, gates, reviews | Characterization tests, refactor, gates, reviews |
| 4. Acceptance validation | Every acceptance criterion | Defect gone, neighbors still work | Behavior unchanged |
| 5. Performance gate | If triggered | If triggered | If triggered |
| 6. Proofs | Scaled | Before-and-after of the defect, test evidence | Test evidence, performance if triggered |
| 7. Merge request | Scaled | Scaled | Scaled |

## Dependencies on pending work

- Mutation testing, performance and screenshot tooling are not selected yet.
- Sequential Thinking is used only once installed pinned from the internal registry over local STDIO (audit finding H3).
- The Living Specification page is not implemented yet.
- The `openspec` CLI is used for validation only if approved and installed locally.
- When the developer chooses to refine, its depth follows the preset (see the `refine` skill).
