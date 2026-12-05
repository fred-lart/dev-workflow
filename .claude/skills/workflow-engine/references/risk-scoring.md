# Risk scoring

*Proposal, to be calibrated on real tasks.*

Score each axis from 0 to 3.

| Axis | 0 | 1 | 2 | 3 |
|------|---|---|---|---|
| **Business impact** | Cosmetic | Minor feature | Core flow | Money, personal data or critical journey |
| **Scope** | One file | One component | Several components or one shared API | Cross-cutting or several services |
| **Uncertainty** | Fully understood | Minor unknowns | Vague criteria or unknown root cause | Poorly understood, untested code |
| **Reversibility** | Trivial to undo | Easy rollback | Rollback needs coordination | Migration or public contract change |

## Preset proposal

- **Lightweight**: no axis above 1 and total of 3 or less
- **Full**: any axis at 3, or total of 8 or more
- **Standard**: everything else

Always show the four scores and the reason for the proposed preset. Ask the developer to confirm or override.
