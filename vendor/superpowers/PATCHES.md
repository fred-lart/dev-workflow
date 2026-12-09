# Superpowers material used in this workflow

| Deployed | From | Status |
|----------|------|--------|
| `.claude/skills/workflow-engine/references/approaches.md` | `brainstorming/SKILL.md`, sections "Lay out the approaches", "Spike to feel things out" and the Approaches part of "Size the Work" | Adapted |
| — | `builder-check-prompt.md` | Kept for provenance; candidate for a completeness check in `/refine` (not deployed) |
| — | The rest of `brainstorming` (opener, playback, design doc, hard gate, visual companion) | Not deployed |

## Kept

- Several real alternatives, weak ones dropped, two or three sketched concretely with trade-offs.
- A recommendation with its reason; the developer picks, in a message dedicated to the choice.
- "One sensible way": say so and why the others don't fit.
- When the developer hands over the how, the choice is recorded as the agent's call, not theirs.
- Throwaway spikes when unsure, never kept without going back through the gate.

## Changed

| Change | Reason |
|--------|--------|
| Runs as a step of planning, after refinement, instead of inside a free-form brainstorm | Fits the workflow phases |
| Alternatives grounded in approved internal sources only (no web recon) | Confidentiality policy |
| Approaches needing an unapproved dependency are flagged for approval | Dependency policy |
| Alternatives framed by type of work (feature, bug, task) | Adaptive workflow |
| Each approach states what it touches and its effect on the risk score | Risk-driven controls |
| Choice recorded in `plan.md` and the merge request; ADR offered when the three gates are met | Traceability, domain-modeling |
| Depth scaled to the preset | Adaptive workflow |
| No design doc in `docs/superpowers/specs/`, no hand-off to `writing-plans` | Our run folder, planner and OpenSpec replace them |
