# Planning

Inputs: research results (criteria, Impact Map, diagnosis or scope), refinement if any, scores and controls, lessons.

1. [Approaches](approaches.md): developer picks how.
2. Delegate to `planner` with the inputs and the chosen approach; it returns the OpenSpec change content ([openspec](openspec.md)). Small bug/task: plan directly. Sequential Thinking only once installed pinned and local.
3. Map plan content to the change:

   | Content | Goes to |
   |---------|---------|
   | Summary | proposal `## Why` |
   | Scope, chosen approach | proposal `## What Changes` |
   | Approaches table | design `## Approaches` |
   | Other decisions | design `## Decisions` |
   | Level matrix + WireMock stubs | design `## Testing strategy` |
   | Decision matrix (if active) | scenarios + design |
   | Budgets (if active) | design `## Performance budgets` |
   | Required proofs | design `## Required proofs` |
   | TDD steps | `tasks.md` |

4. Check before presenting: every AC traced; level matrix and BFF functional minimum met ([test-strategy](test-strategy.md)); report gaps.
5. Performance gate active: measure the baseline on the unmodified revision now; record the revision.
6. Plan approval active: present the change and wait (A-02); record approval. Inactive: write the lite change, state the plan in a few lines, continue unless the developer objects.
7. A significant scope or architecture change during development stops the run for renewed approval.
