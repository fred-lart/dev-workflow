# Superpowers material used in this workflow

| Deployed | From | Status |
|----------|------|--------|
| `.claude/skills/workflow-engine/references/approaches.md` | `brainstorming/SKILL.md`, sections "Lay out the approaches", "Spike to feel things out" and the Approaches part of "Size the Work" | Adapted |
| `.claude/skills/refine/SKILL.md`, section 1 "Look before you ask" and section 2 "Open with a play-back" | `brainstorming`, "Look Before You Ask" and "Your First Message" | Adapted |
| `.claude/skills/refine/SKILL.md`, "Play back as you go" | `brainstorming`, "Play It Back" | Adapted |
| `.claude/skills/refine/SKILL.md`, section 8 step 1, and `.claude/agents/builder-check.md` (the prompt, made a read-only agent and condensed) | `brainstorming`, "Builder check", and `builder-check-prompt.md` | Adapted |
| — | The rest of `brainstorming` (design doc, hard gate, visual companion, opt-out offer) | Not deployed |

## Kept

- Several real alternatives, weak ones dropped, two or three sketched concretely with trade-offs.
- A recommendation with its reason; the developer picks, in a message dedicated to the choice.
- "One sensible way": say so and why the others don't fit.
- When the developer hands over the how, the choice is recorded as the agent's call, not theirs.
- Throwaway spikes when unsure, never kept without going back through the gate.

## Kept in `/refine`

- Read before asking; never ask what the context answers or reopen what is decided.
- An opening play-back of the request (what, for whom, why, what it touches, what could change it), ending with an invitation to correct.
- Ask the why first, as an open question with no options, because suggested answers steer.
- Play back each settled part; what the developer said is theirs, what the agent filled in is a proposal with a reason.
- A fresh agent reads the result as a builder would; its questions are sorted into answered, minor (agent's call, flagged) and theirs, with one extra round at most.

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
| Open questions only until the why is known, then grilling rounds with recommended answers | Combines both methods: no steering on intent, fast rounds on details |
| Builder check run by a read-only agent limited to the repository; questions tied to AC IDs; agent calls logged as *agent* in the decision log | Least privilege, traceability |
| Builder check skipped at light depth | Proportional effort |
