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

1. **Ticket**: retrieve it and its acceptance criteria. Give each criterion a stable identifier (AC-01, AC-02, ...). If there are none, draft them and have the developer confirm.
2. **Existing work**: use the `search-first` skill (approved internal sources only) and `iterative-retrieval` to understand the code involved.
3. **Score the risk** and resolve the controls (engine, steps 2 to 4).
4. **Impact Map** *(if active)*: affected pages, functional components, APIs and services, direct and indirect dependencies; mark each impact as confirmed or potential.
5. **Grill with Docs** *(if active)*: in the main conversation, question the developer to clarify requirements and challenge assumptions. Stop when open questions are answered or explicitly parked.
6. **Domain model**: record business terms, concepts and decisions.
7. **OpenSpec** *(if active)*: formalize the requirements; OpenSpec is the authoritative source. Update the Living Specification page when it exists *(pending)*.

Then continue with planning.
