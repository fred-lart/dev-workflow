---
name: workflow-engine
description: Shared orchestration engine for /feature, /bug and /task. Defines roles, risk scoring, control resolution, phases, escalation, the run record and invariants. Loaded by the entry-point skills, not invoked directly.
user-invocable: false
---

# Workflow Engine

Shared by `/feature`, `/bug` and `/task`. The entry-point skill sets the **type of work** and its **starting point**; this engine runs everything else.

> **Status.** Instructions only, not yet tried on a real task. ECC components were statically audited and the retained ones are vendored with patches (see `docs/audit/ecc-static-audit.md` and `vendor/ecc/`). Items marked *(pending)* are proposals, not verified behavior.

## 1. Roles

| Role | Who | Tools |
|------|-----|-------|
| Orchestrator | The main conversation, following this engine | Project tools, within project permissions |
| Planner | `planner` agent (ECC, vendored) | Read-only |
| Implementer | Main conversation for small changes; `tdd-guide` agent or subagents for larger ones | Read, write, run tests |
| Code reviewer | `code-reviewer` agent (ECC, patched: no shell) | Read-only |
| Security reviewer | `security-reviewer` agent (ECC, patched: no shell) | Read-only |
| Fact finder | A fresh read-only agent used during refinement and research, approved internal sources only | Read-only |
| Acceptance verifier | A fresh agent that did not implement the change | Read-only, plus test results supplied by the orchestrator |
| Human | The developer; human reviewers on the merge request | Approves plans, exceptions, dependencies, replies |

Supporting skills: `refine` (ticket refinement, from Matt Pocock's Grill with Docs), `domain-modeling`, `search-first` (internal sources only), `iterative-retrieval`, `tdd-workflow`.

ECC's Orchestrate is **not** used: the audit showed it only emits commands for the user to paste. This engine is the orchestrator.

## 2. Procedure

1. **Open a run record** (section 5).
2. **Score the risk** on four axes ([risk-scoring](references/risk-scoring.md)).
3. **Resolve the controls** ([controls](references/controls.md)): preset baseline, plus controls triggered by the risk score, minus controls the developer explicitly turns off.
4. **Show the proposal** in a few lines: scores, preset, active controls, and why. Wait for the developer to confirm or adjust.
5. **Run the phases** for this type of work ([phase matrix](references/controls.md#phase-matrix)):

   | # | Phase | Reference |
   |---|-------|-----------|
   | 1 | Research and requirements (starting point set by the entry skill) | entry skill |
   | 2 | Planning: approaches, then detailed plan | [approaches](references/approaches.md), [planning](references/planning.md) |
   | 3 | Development and quality assurance | [development-qa](references/development-qa.md) |
   | 4 | Acceptance criteria validation | [acceptance-validation](references/acceptance-validation.md) |
   | 5 | Performance regression gate | [performance-gate](references/performance-gate.md) |
   | 6 | Proof generation | [proofs](references/proofs.md) |
   | 7 | Merge request composition | [mr-composer](references/mr-composer.md) |

   After the merge request: [review-feedback](references/review-feedback.md) (`/review-feedback`) and [continuous-learning](references/continuous-learning.md).

6. **Re-assess at the end of each phase.** If the risk grew, add the missing controls and tell the developer (escalation). Never lower the level without the developer's explicit agreement, and record it.
7. **Report each phase** in a few lines: phase, active controls, result, escalation if any.

## 3. Human checkpoints

The run stops and waits for the developer at:

- the control proposal (step 4);
- the end of ticket refinement, to confirm a shared understanding before the specification is formalized (when active);
- the choice of approach, when there is more than one sensible way;
- plan approval (when active);
- any new external dependency, scope change, architectural change or exception to a blocking finding;
- the merge request draft, before it is created;
- any reply to reviewers, before it is posted.

## 4. Invariants (every level)

- Never record a human approval or a manual check on someone's behalf.
- Reviewers and the acceptance verifier are independent from the implementation, read-only, and never fix what they report.
- Unresolved critical or high findings block delivery unless the developer approves an explicit, recorded exception.
- Search only approved internal resources. No public search, no external MCP servers that are not approved.
- No new external dependency without human approval; install only from the approved internal registry.
- Reuse the project's tooling and Git hooks. Do not run a check the project already runs.
- Never modify upstream repositories or vendored files in `vendor/`.
- Mask sensitive data in every artifact.
- Say what was verified and what is assumed.

## 5. Run record

Keep the run's artifacts in one local folder: `.workflow/<ticket-id>/` at the project root.

| File | Content |
|------|---------|
| `record.md` | Type, scores, preset, active and disabled controls with reasons, approvals (who, when, what), escalations, exceptions |
| `refinement.md` | Refined criteria, decision log, out of scope, facts, open questions |
| `plan.md` | The approved plan |
| `traceability.md` | Acceptance criteria matrix |
| `proofs/` | Evidence, with an index tied to the code revision |

The folder is not committed by default: proofs can contain sensitive data. Whether to commit it, attach it to the merge request or keep it local is a project decision *(pending)*.
