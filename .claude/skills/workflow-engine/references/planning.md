# Phase: Planning

*Skeleton. ECC Planner is used only once audited and pinned. Until then, plan directly in the main conversation.*

## Inputs

Ticket, acceptance criteria (feature), diagnosis (bug) or scope (task), Impact Map, risk score and active controls.

## Steps

1. **Implementation plan**: ordered, small, verifiable steps. Name the files and components touched, and the order of changes.
2. **Scope**: list what is in scope and what is explicitly out of scope.
3. **Complex decisions**: use Sequential Thinking when several options have real trade-offs (local STDIO only, logs kept local). Record the chosen option and why.
4. **Testing strategy**: which behavior is covered at which level (unit, integration, E2E), without duplicating across levels.
5. **Business decision matrix** *(if active)*: list every input condition and expected outcome. It becomes the parameterized test table.
6. **Performance scenarios and budgets** *(if the performance gate is active)*: scenarios, metrics, thresholds, and how the baseline is measured.
7. **Baseline measurements** *(if the performance gate is active)*: capture before any code change, on the current revision.
8. **Required proofs**: list the evidence that must exist at delivery.

## Approval

- If *human approval of the plan* is active: present the plan and stop. Do not start implementation until the developer explicitly approves.
- If it is inactive (low risk): state the plan in a few lines and proceed, unless the developer objects.
- Significant scope or architectural change during development: stop and request renewed approval.
- Never record approval on the developer's behalf.

## Output

A plan with the sections above, sized to the active preset. Update the Living Specification page when it is active.
