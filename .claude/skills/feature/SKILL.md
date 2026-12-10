---
name: feature
description: New feature or business logic change, ticket to merge request, risk-adaptive. Not for defects (/bug) or no-behavior-change work (/task).
argument-hint: "[--light|--standard|--full] [--refine] <ticket or description>"
disable-model-invocation: true
---

# /feature

Type `feature`. Run the [workflow engine](../workflow-engine/SKILL.md). Arguments: `$ARGUMENTS`.

Research:
1. Ticket and AC IDs ([ticket intake](../workflow-engine/references/ticket-intake.md)); start from an existing `refinement.md` if any.
2. Existing code and internal packages: `search-first`.
3. Score risk, resolve controls (engine steps 2–4).
4. [Impact Map](../workflow-engine/references/impact-map.md) if active.
5. Refinement: only if `--refine` or the developer accepts your offer (uncertainty ≥2); skip if already confirmed. Otherwise ask only what ticket and code cannot answer.
6. New business terms: `domain-modeling`.

Then planning.
