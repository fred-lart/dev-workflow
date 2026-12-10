# Approaches

*From Superpowers' `brainstorming` (MIT); see `vendor/superpowers/PATCHES.md`.*

Choose how to build it, after requirements are settled, before the detailed plan.

1. Ground alternatives in the code, existing patterns, ADRs and `search-first` results. Drop those against the goal, ruled out by code/ADRs, or needing an unapproved dependency (keep one only if clearly better; flag it, N-03). Keep two or three; `planner` may draft them.

   | Type | Alternatives concern |
   |------|----------------------|
   | `feature` | Where logic lives, data model, reuse vs new, UI pattern |
   | `bug` | Fix at symptom vs root cause; fix scope |
   | `task` | Big bang vs incremental, compatibility layer, step order |

2. One message, nothing else in it: per approach, how it works, what it touches, trade-offs (complexity, risk, reversibility, performance, effort, consistency, test effort), effect on risk score. Recommend one with the reason; ask.
   - Only one sensible way: say so, one line per discarded option.
   - Developer says "your call": take the recommendation, record *agent's call*.
   - `--full` and still unsure: offer a throwaway spike (needs a yes, minimal tests, never kept).
3. Record in design `## Approaches` (approach, summary, trade-offs, outcome: picked by developer / *agent's call* / rejected, reason) and one line in proposal `## What Changes`. Hard to reverse + surprising + real trade-off: offer a workspace ADR (`domain-modeling`). Re-score risk.

| Preset | Depth |
|--------|-------|
| `--light` | One line, unless alternatives differ in risk |
| `--standard` | Two or three, sketched |
| `--full` | Two or three in detail; spike if unsure; ADR considered |
