---
name: workflow-engine
description: Orchestration engine for /feature, /bug and /task: roles, risk, controls, phases, checkpoints, workspace. Loaded by the entry skills.
user-invocable: false
---

# Workflow engine

The entry skill sets the type (`feature`, `bug`, `task`) and the research steps; this engine runs the rest.

Rules: `~/.claude/dev-workflow/RULES.md` (N-xx, A-xx). If N-01 is not in context, read that file and tell the developer the install is incomplete; if it is missing, stop.

## Roles

| Role | Who |
|------|-----|
| Orchestrator | Main conversation |
| Planner | `planner` agent (read-only) |
| Implementer | Main conversation, or `tdd-guide` for larger work |
| Reviewers | `code-reviewer`, `security-reviewer` (read-only, no shell: pass them the diff and tool outputs) |
| Fact finder | `fact-finder` (read-only) |
| Builder check | `builder-check` (read-only, `/refine`) |
| Acceptance verifier | `acceptance-verifier` (read-only, fresh context) |
| Human | Developer; MR reviewers |

## Procedure

1. Workspace `~/.dev-workflow/<project>/` missing → stop, ask for `/workflow-setup`. Create `<ticket-id>/record.md` from the template. Read `lessons.md`; say which lessons apply.
2. Score risk ([risk-scoring](references/risk-scoring.md)).
3. Resolve controls ([controls](references/controls.md)).
4. Show scores, preset, active controls, reasons. Wait.
5. Run the phases for the type ([phase matrix](references/controls.md#phase-matrix)):

   | Phase | Reference |
   |-------|-----------|
   | 1 Research | entry skill, [ticket-intake](references/ticket-intake.md), [impact-map](references/impact-map.md) |
   | 2 Planning | [approaches](references/approaches.md), [planning](references/planning.md), [openspec](references/openspec.md) |
   | 3 Development and QA | [development-qa](references/development-qa.md), [test-strategy](references/test-strategy.md) |
   | 4 Acceptance validation | [acceptance-validation](references/acceptance-validation.md) |
   | 5 Performance gate | [performance-gate](references/performance-gate.md) |
   | 6 Proofs | [proofs](references/proofs.md) |
   | 7 Merge request | [mr-composer](references/mr-composer.md), [evidence-pack](references/evidence-pack.md) |
   | After | [review-feedback](references/review-feedback.md), [continuous-learning](references/continuous-learning.md) |

6. After each phase: re-score; if risk grew, add controls and tell the developer. Never lower them (N-14).
7. Report each phase in a few lines: controls, result, escalation.

## Checkpoints (A-02)

Wait for the developer at: control proposal; offer to refine; end of refinement; approach choice (if several); OpenSpec change approval (if plan approval active); any new dependency, scope or architecture change, or exception; MR draft; evidence pack; replies to reviewers.

## Workspace

Repository: only `openspec/changes/<change-id>/`, code and tests (N-01). Existing repo glossary/ADRs/docs are read, never edited.

`~/.dev-workflow/` (or `$DEV_WORKFLOW_HOME`); `<project>` = remote path with `/` → `-`, or the folder name. Files come from `~/.claude/dev-workflow/templates/` with their marker line (A-07); copy to `history/` before overwriting (A-05).

| Path | Content |
|------|---------|
| `<project>/approved-sources.md` | Only allowed sources (N-02) |
| `<project>/lessons.md` | Confirmed lessons, risk calibration |
| `<project>/domain/GLOSSARY.md`, `domain/adr/` | Domain language, ADRs |
| `<project>/<ticket-id>/ticket.md` | Ticket snapshot |
| `<ticket-id>/record.md` | Scores, preset, controls (on/off with reason), approvals, escalations, exceptions, gate results, what was posted |
| `<ticket-id>/refinement.md` | Refinement, if run |
| `<ticket-id>/impact-map.md` | Impact Map, if active |
| `<ticket-id>/traceability.md` | Criteria matrix |
| `<ticket-id>/proofs/` | Proofs; TDD reports in `proofs/tdd/*.tdd.md` |
| `<ticket-id>/history/` | Earlier versions |

Reviewers get workspace content only through the [evidence pack](references/evidence-pack.md) on the MR.
