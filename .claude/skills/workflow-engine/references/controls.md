# Controls

**Active = preset baseline + risk-triggered − developer opt-outs.** *Always* controls cannot be turned off. Opt-outs need the developer's explicit agreement and reason, recorded and shown in the MR (N-14). Escalation adds controls; nothing removes them silently.

## Catalogue

| Control | Triggered when | Preset baseline |
|---------|----------------|-----------------|
| Sonar gate on new code (lines, conditions) | *Always* | all |
| Independent code review | *Always* | all |
| Acceptance validation with evidence | *Always* (scaled to the type) | all |
| Root-cause diagnosis | *Always* for `bug` | all |
| Characterization tests before changing | `task` on code with insufficient coverage | all |
| Ticket refinement (`refine`) | Opt-in: offered when uncertainty ≥ 2 or a bug's expected behavior / task's scope is unclear; runs only if wanted (`--refine`, `/refine`) | none |
| OpenSpec change (the reviewable artifact) | *Always*, scaled: lite for light, full for standard and full | all |
| Impact Map | Scope ≥ 2 | standard, full |
| Test pyramid, level matrix ([test-strategy](test-strategy.md)) | *Always* | all |
| BFF functional tests with WireMock | *Always* when a BFF endpoint is added or modified | all |
| Business decision matrix and parameterized tests | Business impact ≥ 2 | standard, full |
| Mutation testing, scoped to the change | Business impact ≥ 2 | full |
| Security review | Authentication, authorization, personal data, user input, secrets, new dependency | full |
| Performance regression gate | The change touches an API, an SQL query or rendering | full |
| Approach selection (developer picks) | More than one sensible way to build it | standard, full; light only if alternatives differ in risk |
| Plan approval | Reversibility ≥ 2 or business impact ≥ 2 | standard, full |
| Full merge request dossier | Comprehensive preset, or four or more optional controls active | full |

## Presets

| Preset | Baseline |
|--------|----------|
| `--light` | *Always* controls; plan stated, not approved, unless risk triggers approval |
| `--standard` | + plan approval, Impact Map, decision matrix, full OpenSpec change |
| `--full` | Every control |

## Phase matrix

| Phase | `feature` | `bug` | `task` |
|-------|-----------|-------|--------|
| 1 Research | Criteria, Impact Map, refinement if wanted | Reproduce, diagnose, failing test | Scope, non-regression risks, coverage check |
| 2 Planning | Approaches, OpenSpec change | Symptom vs root fix, OpenSpec change | Migration approaches, OpenSpec change (`skip_specs` if unchanged behavior) |
| 3 Dev and QA | TDD, gates, reviews | TDD from the failing test | Characterization tests, change, gates, reviews |
| 4 Acceptance | Every criterion | Defect gone, neighbors work | Behavior unchanged |
| 5 Performance | If triggered | If triggered | If triggered |
| 6 Proofs | Scaled | Before/after of the defect, test evidence | Test evidence, performance if triggered |
| 7 MR | Scaled | Scaled | Scaled |

Pending: mutation, performance and screenshot tooling; Sequential Thinking (pinned, local STDIO only); Living Specification page; `openspec` CLI (validation only, if approved).
