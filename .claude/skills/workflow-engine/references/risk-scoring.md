# Risk scoring

*Proposal, to be calibrated on real tasks.*

Score each axis from 0 to 3, from the ticket and what research found. Give a one-line reason per score. Check the **Risk calibration** table of `~/.dev-workflow/<project>/lessons.md` first: if a similar ticket was scored wrong before, say so and adjust.

| Axis | 0 | 1 | 2 | 3 |
|------|---|---|---|---|
| **Business impact** | Cosmetic | Minor feature | Core flow | Money, personal data or critical journey |
| **Scope** | One file | One component | Several components or one shared API | Cross-cutting or several services |
| **Uncertainty** | Fully understood | Minor unknowns | Vague criteria or unknown root cause | Poorly understood, untested code |
| **Reversibility** | Trivial to undo | Easy rollback | Rollback needs coordination | Migration or public contract change |

## Preset proposal

- **Lightweight**: no axis above 1, and a total of 3 or less
- **Comprehensive**: any axis at 3, or a total of 8 or more
- **Standard**: everything else

## When to re-score

Re-score at the end of each phase, and immediately when:

- a bug's root cause lies in shared code or several components;
- the Impact Map finds a dependency that was not expected;
- the change needs a migration or touches a public contract;
- tests reveal untested legacy code in the path of the change.

A higher score adds controls (escalation). A lower score never removes controls on its own.
