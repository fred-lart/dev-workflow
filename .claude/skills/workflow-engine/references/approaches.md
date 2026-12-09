# Planning step: Approaches

*Adapted from the "Lay out the approaches" part of Superpowers' `brainstorming` skill (MIT). Origin and changes: `vendor/superpowers/PATCHES.md`.*

Choose **how** to build it before planning the details. This step comes after the requirements are settled (refinement confirmed, or research done) and before the detailed plan.

## 1. Find the alternatives

- Ground them in what the project actually does: read the code involved, existing patterns, ADRs, and what `search-first` found in approved internal sources.
- Come up with several real ways of building it, then drop the weak ones:
  - those that work against the goal of the ticket;
  - those the existing code, ADRs or constraints rule out;
  - those that need an unapproved dependency (keep one only if it is clearly better, and flag the dependency for approval).
- Keep the two or three that remain. The `planner` agent (read-only) may help draft them.

By type of work, alternatives are typically:

| Type | Alternatives are about |
|------|------------------------|
| `feature` | Where the logic lives, data model, reuse vs new component, UI pattern |
| `bug` | Local fix at the symptom vs fix at the root cause in shared code; scope of the fix |
| `task` | Migration strategy: big bang vs incremental, compatibility layer, order of steps |

## 2. Present them in a message of their own

For each approach, concretely enough to picture:

- **How it works**, in a few lines.
- **What it touches**: files, components, APIs, data.
- **Trade-offs**: complexity, risk, reversibility, performance, effort, consistency with existing patterns, test effort.
- **Effect on the risk score**, if it changes any axis.

Then recommend one and say why, and ask which way to go. Nothing else goes in that message.

- **One sensible way only**: say so, and explain in a line each why the others don't fit.
- **The developer hands over the how** ("your call"): say you go with your recommendation, and record it as *your call*, not as something they chose.
- **Still unsure between two** *(full preset)*: offer a throwaway spike to compare them. It needs the developer's yes, has no or minimal tests, and is never kept: keeping it is a new decision that goes back through planning.

## 3. Record the choice

In the OpenSpec change's `design.md`, section **Approaches** (one-line summary of the chosen approach in `proposal.md`):

| Approach | Summary | Trade-offs | Outcome |
|----------|---------|------------|---------|
| A | ... | ... | **Picked** by the developer / *my call* — reason |
| B | ... | ... | Rejected — reason |

- The choice and its reason always go into `design.md`. If it is also hard to reverse, surprising without context and a real trade-off, offer an ADR in the local workspace (`domain/adr/`, `domain-modeling` format).
- Re-score the risk with the chosen approach, then continue with the detailed plan.

## Depth

| Preset | Depth |
|--------|-------|
| `--light` | State the approach in one line, unless the alternatives differ in risk; then present them briefly |
| `--standard` | Two or three approaches sketched, developer picks |
| `--full` | Two or three approaches sketched in detail, spike offered when unsure, ADR considered |
