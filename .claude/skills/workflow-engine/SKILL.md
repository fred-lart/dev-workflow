---
name: workflow-engine
description: Shared orchestration engine for /feature, /bug and /task. Defines the phases, risk scoring, control activation, escalation and invariants. Loaded by the entry-point skills, not invoked directly.
user-invocable: false
---

# Workflow Engine

Shared by `/feature`, `/bug` and `/task`. The entry-point skill sets the **type of work** and its **starting point**. This engine does the rest.

> Status: skeleton. ECC components are provisional until the static security audit is complete. Anything marked *(pending)* is a proposal, not verified behavior.

## 1. Inputs

- `type`: `feature` | `bug` | `task` (set by the entry-point skill)
- `preset` (optional): `--light` | `--standard` | `--full`
- Ticket reference or free-text description

## 2. Procedure

1. **Assess risk** — score the four axes (see [risk-scoring](references/risk-scoring.md)).
2. **Propose a preset** — show the score and the reason (e.g. "Standard: high business impact, low scope"). A manual preset overrides the proposal. Any single control may be adjusted by the developer.
3. **Activate controls** — derive the active controls from the score (see [controls](references/controls.md)).
4. **Run the phases** in order, skipping phases whose controls are inactive:
   1. Research and requirements discovery (starting point depends on `type`)
   2. Planning
   3. Development and quality assurance (TDD, quality gates, independent reviews)
   4. Acceptance criteria validation
   5. Performance regression gate
   6. Proof generation
   7. Merge request composition
5. **Re-assess** at the end of every phase. If the risk grew, activate the missing controls and tell the developer (escalation). Never silently lower the level.

## 3. Phase references

- Planning: [planning](references/planning.md)
- Development and quality assurance: [development-qa](references/development-qa.md)
- Acceptance criteria validation: [acceptance-validation](references/acceptance-validation.md)
- Performance regression gate: [performance-gate](references/performance-gate.md)
- Proof generation: [proofs](references/proofs.md)
- Merge request composition: [mr-composer](references/mr-composer.md)
- Review feedback: [review-feedback](references/review-feedback.md)
- Continuous learning: [continuous-learning](references/continuous-learning.md)

## 4. Starting point by type

| Type | Research phase becomes |
|------|------------------------|
| `feature` | Specify: ticket, acceptance criteria, impact map, OpenSpec |
| `bug` | Reproduce, diagnose the root cause, write a failing test (RED) |
| `task` | Frame scope and non-regression risks; no business acceptance criteria |

## 5. Invariants (apply at every level)

- Human approval is never recorded on behalf of a reviewer.
- Reviewer agents are independent from implementation agents, read-only, and never fix their own findings.
- Unresolved critical or high-severity findings block delivery unless an explicit exception is approved.
- Search only approved internal resources. No automatic public searches.
- Introducing an external dependency requires human approval.
- Reuse existing project tooling and Git hooks. Do not duplicate checks already performed.
- Do not modify upstream repositories.
- Distinguish verified behavior from assumptions in everything reported.

## 6. Output

At the end of each phase, report in a few lines: phase, active controls, result, and any escalation. Keep the report proportional to the active preset.
