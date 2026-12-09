---
name: feature
description: Develop a new feature or business logic change from ticket to merge request with a risk-adaptive workflow. Use for new functionality. Not for a defect in specified behavior (/bug) or work with no behavior change (/task).
argument-hint: "[--light|--standard|--full] [--refine] <ticket or description>"
disable-model-invocation: true
---

# /feature

Type of work: **feature**. Run the [workflow engine](../workflow-engine/SKILL.md) with this starting point.

Arguments: `$ARGUMENTS`

## Research and requirements

1. **Ticket**: retrieve it and its acceptance criteria as [ticket intake](../workflow-engine/references/ticket-intake.md) describes. Give each criterion a stable identifier (AC-01, AC-02, ...). If a refinement already exists for this ticket in the local workspace (`~/.dev-workflow/<project>/<ticket-id>/refinement.md`), start from it and its criteria.
2. **Existing work**: use the `search-first` skill (approved internal sources only) and `iterative-retrieval` to understand the code involved.
3. **Score the risk** and resolve the controls (engine, steps 2 to 4).
4. **Impact Map** *(if active)*: affected pages, functional components, APIs and services, direct and indirect dependencies; mark each impact as confirmed or potential. Method and output: [impact-map](../workflow-engine/references/impact-map.md).
5. **Ticket refinement** *(opt-in)*: run the `refine` skill only if the developer wants it: when they pass `--refine`, or when you offer it (uncertainty ≥ 2) and they accept. Skip it if a confirmed refinement already exists. Without refinement, ask only the questions the ticket and the code cannot answer.
6. **Domain model**: when refinement is not run, still apply the `domain-modeling` discipline to any new business term.
7. **Requirements are settled; the OpenSpec change comes next.** It is written in planning, after the approach is chosen, so it reflects what will be built (see [openspec](../workflow-engine/references/openspec.md)). Update the Living Specification page when it exists *(pending)*.

Then continue with planning.
