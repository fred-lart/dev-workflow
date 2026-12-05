---
name: task
description: Carry out a technical task such as refactoring, dependency upgrade, configuration change or tech debt, with non-regression focus. Use when there is no new business behavior.
argument-hint: "[--light|--standard|--full] <ticket or description>"
disable-model-invocation: true
---

# /task

Type of work: **task**. Follow the [workflow engine](../workflow-engine/SKILL.md).

Arguments: `$ARGUMENTS`

## Starting point

1. Retrieve the ticket and state the goal and what must **not** change.
2. Frame the scope and list non-regression risks.
3. Check existing test coverage on the affected code. Add characterization tests first if coverage is insufficient.
4. Plan the change in small, verifiable steps.

## Notes

- No business acceptance criteria are required. Behavior must stay identical unless the ticket says otherwise.
- Dependency upgrades need human approval and must use the approved internal registry.
- Performance gate applies when the change can affect runtime behavior.
