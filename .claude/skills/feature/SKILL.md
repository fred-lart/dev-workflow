---
name: feature
description: Develop a new feature or business logic change from ticket to merge request, with a risk-adaptive workflow. Use for new functionality.
argument-hint: "[--light|--standard|--full] <ticket or description>"
disable-model-invocation: true
---

# /feature

Type of work: **feature**. Follow the [workflow engine](../workflow-engine/SKILL.md).

Arguments: `$ARGUMENTS`

## Starting point

1. Retrieve the ticket and its acceptance criteria. Assign stable identifiers (AC-01, AC-02, ...).
2. Search approved internal resources only (Search First, Iterative Retrieval).
3. Build the Impact Map if scope warrants it.
4. Grill the developer in the main conversation to clarify requirements and challenge assumptions.
5. Document domain concepts and decisions.
6. Formalize requirements in OpenSpec and update the Living Specification page.

Then continue with Planning and the remaining phases of the engine.
