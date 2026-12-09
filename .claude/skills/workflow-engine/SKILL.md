---
name: workflow-engine
description: Shared orchestration engine for /feature, /bug and /task. Defines roles, risk scoring, control resolution, phases, escalation, the run record, and where the rules (RULES.md, N-xx and A-xx) apply. Loaded by the entry-point skills, not invoked directly.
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
| Fact finder | `fact-finder` agent: answers factual questions with `path:line` sources during refinement and research | Read-only (`Read`, `Grep`, `Glob`; no shell, no web) |
| Builder check | `builder-check` agent: reads a refined ticket as its builder would (`/refine`) | Read-only (no shell, no web) |
| Acceptance verifier | `acceptance-verifier` agent, a fresh context that did not implement the change | Read-only, plus test results supplied by the orchestrator |
| Human | The developer; human reviewers on the merge request | Approves plans, exceptions, dependencies, replies |

Read-only is enforced by each agent's `tools` list in `.claude/agents/`, not only by instructions.

Supporting skills: `refine` (ticket refinement, from Matt Pocock's Grill with Docs), `domain-modeling`, `search-first` (internal sources only), `iterative-retrieval`, `tdd-workflow`.

ECC's Orchestrate is **not** used: the audit showed it only emits commands for the user to paste. This engine is the orchestrator.

## 2. Procedure

1. **Open the run record** in the local workspace (section 5), created from `~/.claude/dev-workflow/templates/ticket/record.md`. If `~/.dev-workflow/<project>/` does not exist, stop and ask the developer to run `/workflow-setup`.
   Read `~/.dev-workflow/<project>/lessons.md` and keep the lessons that apply to this ticket in mind; say which ones you are applying.
2. **Score the risk** on four axes ([risk-scoring](references/risk-scoring.md)).
3. **Resolve the controls** ([controls](references/controls.md)): preset baseline, plus controls triggered by the risk score, minus controls the developer explicitly turns off.
4. **Show the proposal** in a few lines: scores, preset, active controls, and why. Wait for the developer to confirm or adjust.
5. **Run the phases** for this type of work ([phase matrix](references/controls.md#phase-matrix)):

   | # | Phase | Reference |
   |---|-------|-----------|
   | 1 | Research and requirements (starting point set by the entry skill) | entry skill, [ticket-intake](references/ticket-intake.md), [impact-map](references/impact-map.md) |
   | 2 | Planning: approaches, detailed plan, OpenSpec change | [approaches](references/approaches.md), [planning](references/planning.md), [openspec](references/openspec.md) |
   | 3 | Development and quality assurance | [development-qa](references/development-qa.md), [test-strategy](references/test-strategy.md) |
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
- the offer to refine the ticket: refinement runs only if the developer wants it;
- the end of ticket refinement, to confirm a shared understanding (when refinement was chosen);
- the choice of approach, when there is more than one sensible way;
- approval of the OpenSpec change before implementation (when plan approval is active);
- any new external dependency, scope change, architectural change or exception to a blocking finding;
- the merge request draft, before it is created;
- the evidence pack (list and masked content), before it is posted;
- any reply to reviewers, before it is posted.

## 4. Rules

The rules in `~/.claude/dev-workflow/RULES.md` apply throughout: the **Never** rules N-01 to N-17, the **Always** rules A-01 to A-08, and the routing table. They are loaded in every session through `~/.claude/CLAUDE.md` (see `user-level/INSTALL.md` in the orchestrator repository).

**If rule N-01 is not in your context, read `~/.claude/dev-workflow/RULES.md` before going further, and tell the developer the install is incomplete.** If the file does not exist, stop the run.

Where each rule matters most:

| Phase | Rules |
|-------|-------|
| Everywhere | N-01 (only the OpenSpec change, code and tests in git), N-05 (mask), N-08 (no upstream code), N-10 (one project), A-05 (history), A-07 (marker line) |
| Research and refinement | N-02 (approved sources only), N-15 (facts are yours, decisions are theirs), A-03 (sources) |
| Controls and planning | N-14 (never lower controls silently), A-02 (checkpoints), A-08 (level matrix in the plan) |
| Development | N-11 (RED first), N-12 (evidence before ticking), A-08 (test pyramid, BFF functional tests with WireMock), N-17 (no real downstream services), N-03 (no install), N-06 (hooks and CI untouched), A-06 (project tooling) |
| Reviews and acceptance | A-08 (required tests present), N-13 (independent, read-only), N-16 (blocking findings), N-09 (no approval on someone's behalf) |
| Proofs | A-04 (revision), N-12 (no reused or invented evidence) |
| Merge request, evidence pack, replies | N-04 (nothing sent without approval of the exact content), N-05, N-09 |

## 5. Where things live

Two places, on purpose.

**In the repository (committed, reviewed): only the OpenSpec change, with the code and tests it describes.**

- The **OpenSpec change** in `openspec/changes/<change-id>/` is the single workflow artifact kept in git. It is self-sufficient for review (see [openspec](references/openspec.md)).
- The workflow writes no other file into the repository: no glossary, ADR, plan, evidence report, proof or configuration. Existing project documents (a glossary, ADRs, docs) are read as input and never edited.

**In the developer's local workspace (never committed, never sent anywhere):**

The workspace root is `~/.dev-workflow/`, or `$DEV_WORKFLOW_HOME` if set. `<project>` is the repository's remote path with `/` replaced by `-` (for example `group-subgroup-repo`), or the folder name when there is no remote.

Per project, `~/.dev-workflow/<project>/`:

| Path | Content |
|------|---------|
| `approved-sources.md` | The only sources research may use (N-02); created by `/workflow-setup` |
| `lessons.md` | Confirmed lessons and risk calibration from earlier runs; read at step 1, written by [continuous-learning](references/continuous-learning.md) |
| `domain/GLOSSARY.md` | The project's domain language (or `domain/GLOSSARY-MAP.md` with one glossary per context) |
| `domain/adr/` | Architecture decision records, `0001-slug.md`, ... |

Per ticket, `~/.dev-workflow/<project>/<ticket-id>/`:

| File | Content |
|------|---------|
| `ticket.md` | Snapshot of the ticket as read, masked, with AC IDs ([ticket-intake](references/ticket-intake.md)) |
| `impact-map.md` | Impact Map, when active ([impact-map](references/impact-map.md)) |
| `record.md` | Type, scores, preset, active and disabled controls with reasons, approvals (who, when, what), escalations, exceptions |
| `refinement.md` | Refinement output, when the developer chose to refine: criteria, decision log, facts, open questions |
| `traceability.md` | Acceptance criteria matrix with evidence |
| `proofs/` | Evidence and its index, tied to the code revision |
| `history/` | Earlier versions: before a file is rewritten, the previous version is copied here with a timestamp (`refinement.2026-12-09T14-30.md`). Nothing is deleted |

- The workspace keeps the history of every run on the developer's machine across sessions.
- One folder per project; an agent working on one project never reads another project's workspace.
- Workspace files are created from the templates in `~/.claude/dev-workflow/templates/` (`project/` and `ticket/`), keeping their marker line. Every workspace file starts with its marker line, `<!-- dev-workflow:<kind> -->` (A-07); TDD evidence reports end in `.tdd.md`. The guard hook uses both to keep them out of repositories (N-01).
- Claude Code must be allowed to read and write the workspace: the user-level settings add `~/.dev-workflow` to `permissions.additionalDirectories` (see `user-level/INSTALL.md`).

**On the merge request (GitLab, outside git history):**

What reviewers need from the workspace (traceability, TDD evidence, refinement decisions, glossary and ADR excerpts, screenshots and reports) is posted as an [evidence pack](references/evidence-pack.md): one dedicated comment plus uploaded attachments, masked, posted only after the developer approves, and tied to the code revision.
