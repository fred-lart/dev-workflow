# Phase: Planning

## Inputs

Research results (criteria and Impact Map for a feature, diagnosis for a bug, scope for a task), risk scores and active controls from the run record.

## Approaches first

Before the detailed plan, run the [approaches](approaches.md) step: present two or three ways of building it with their trade-offs, recommend one, and let the developer pick. The detailed plan builds on the chosen approach.

## Who plans

Delegate to the `planner` agent (read-only). Give it the inputs above and the chosen approach, and ask for the plan **in the format below**, not its default template. For a short bug or task plan, the orchestrator may plan directly.

Use Sequential Thinking for decisions with real trade-offs, only once it is installed pinned and local (see controls). Without it, list the options, their trade-offs and the choice in the plan.

## Plan format

1. **Summary**: two or three sentences.
2. **Scope**: in scope, and explicitly out of scope.
3. **Steps**: ordered, small, verifiable. For each: files or components, what changes, dependencies, risk.
4. **Approaches**: the table from the approaches step (considered, trade-offs, picked, by whom, why).
5. **Other decisions**: further options considered within the chosen approach, choice, reason.
6. **Testing strategy**: which behavior is proven at which level (unit, integration, E2E), with no duplication across levels. Map each acceptance criterion (AC-xx) to its tests.
7. **Business decision matrix** *(if active)*: every input condition and expected outcome; it becomes the parameterized test table.
8. **Performance** *(if active)*: scenarios, metrics, budgets, and how the baseline is measured.
9. **Required proofs**: the evidence that must exist at delivery.

## Baseline

If the performance gate is active, measure the baseline now, on the unmodified revision, and record the revision.

## Approval

- **Plan approval active**: present the plan and stop. Implementation starts only after the developer explicitly approves. Record the approval in the run record.
- **Inactive**: state the plan in a few lines and continue unless the developer objects.
- **During development**, a significant scope or architectural change stops the run for renewed approval.

## Output

`plan.md` in the run folder, sized to the active controls.
