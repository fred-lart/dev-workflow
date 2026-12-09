---
name: feature
description: Develop a new feature or business logic change from ticket to merge request with a risk-adaptive workflow. Use for new functionality.
argument-hint: "[--light|--standard|--full] <ticket or description>"
disable-model-invocation: true
---

# /feature

Type of work: **feature**. Run the [workflow engine](../workflow-engine/SKILL.md) with this starting point.

Arguments: `$ARGUMENTS`

## Research and requirements

1. **Ticket**: retrieve it and its acceptance criteria. Give each criterion a stable identifier (AC-01, AC-02, ...). If `.workflow/<ticket-id>/refinement.md` already exists from a `/refine` run, start from it and its criteria.
2. **Existing work**: use the `search-first` skill (approved internal sources only) and `iterative-retrieval` to understand the code involved.
3. **Score the risk** and resolve the controls (engine, steps 2 to 4).
4. **Impact Map** *(if active)*: affected pages, functional components, APIs and services, direct and indirect dependencies; mark each impact as confirmed or potential.
5. **Ticket refinement** *(if active)*: run the `refine` skill in the main conversation (Grill with Docs method). It settles the open decisions, sharpens the criteria, writes the decision log and updates the glossary and ADRs. Skip it if a confirmed refinement already exists.
6. **Domain model**: when refinement is not active, still apply the `domain-modeling` discipline to any new business term.
7. **OpenSpec** *(if active)*: formalize the requirements from `refinement.md`; OpenSpec is then the authoritative source. Update the Living Specification page when it exists *(pending)*.

Then continue with planning.
