# Phase: Planning

## Inputs

Research results (criteria and Impact Map for a feature, diagnosis for a bug, scope for a task), the refinement if the developer chose one, risk scores and active controls from the run record.

## Approaches first

Before the detailed plan, run the [approaches](approaches.md) step: present two or three ways of building it with their trade-offs, recommend one, and let the developer pick. The detailed plan builds on the chosen approach.

## Who plans

Delegate to the `planner` agent (read-only). Give it the inputs above and the chosen approach, and ask for the plan **in the format below**, not its default template. For a short bug or task plan, the orchestrator may plan directly.

Use Sequential Thinking for decisions with real trade-offs, only once it is installed pinned and local (see controls). Without it, list the options, their trade-offs and the choice in the plan.

## Plan content

The plan is written directly into the OpenSpec change (see [openspec](openspec.md)); there is no separate plan file. Where each part goes is shown in brackets.


1. **Summary**: two or three sentences *(proposal: Why)*.
2. **Scope**: in scope, and explicitly out of scope *(proposal: What Changes)*.
3. **Tasks**: the TDD plan, one group per behavior in dependency order, each with RED, GREEN and optional REFACTOR tasks and how each is verified, in the format given in [openspec](openspec.md#tasksmd-the-tdd-plan) *(tasks.md; file list and risks in design.md)*.
4. **Approaches**: the table from the approaches step (considered, trade-offs, picked, by whom, why) *(design.md: Approaches; one-line summary in proposal: What Changes)*.
5. **Other decisions**: further options considered within the chosen approach, choice, reason *(design.md: Decisions)*.
6. **Testing strategy**: the level matrix from [test-strategy](test-strategy.md): one row per spec scenario with its level (unit, BFF functional, webapp integration, E2E) and, for functional rows, the WireMock stubs needed. Check it against the required minimum for each BFF endpoint touched before presenting the change; report gaps. Map each acceptance criterion (AC-xx) to its tests *(design.md)*.
7. **Business decision matrix** *(if active)*: every input condition and expected outcome; it becomes the parameterized test table *(scenarios in the delta specs; matrix in design.md)*.
8. **Performance** *(if active)*: scenarios, metrics, budgets, and how the baseline is measured *(design.md)*.
9. **Required proofs**: the evidence that must exist at delivery *(design.md)*.

## Baseline

If the performance gate is active, measure the baseline now, on the unmodified revision, and record the revision.

## Approval

- **Plan approval active**: present the OpenSpec change and stop. Implementation starts only after the developer explicitly approves it. Record the approval in the run record.
- **Inactive**: write the lite OpenSpec change, state the plan in a few lines and continue unless the developer objects.
- **During development**, a significant scope or architectural change stops the run for renewed approval.

## Output

The OpenSpec change in `openspec/changes/<change-id>/`, written after the approach is chosen, self-sufficient for review and sized to the preset.
