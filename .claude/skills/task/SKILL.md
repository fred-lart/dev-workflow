---
name: task
description: Refactor, dependency upgrade, configuration or tech debt with a non-regression focus. Not for anything that changes behavior (/feature).
argument-hint: "[--light|--standard|--full] [--refine] <ticket or description>"
disable-model-invocation: true
---

# /task

Type `task`. Run the [workflow engine](../workflow-engine/SKILL.md). Arguments: `$ARGUMENTS`.

Research:
1. Ticket ([ticket intake](../workflow-engine/references/ticket-intake.md)): goal, and what must not change. Unclear → offer `refine --light`.
2. Scope and non-regression risks; [Impact Map](../workflow-engine/references/impact-map.md) if active.
3. Coverage of affected code; insufficient → plan `PIN:` characterization tests first.
4. Score risk, resolve controls.

Behavior stays identical unless the ticket says otherwise. Dependency changes: approval, internal registry, security review triggered. Performance gate if runtime behavior can change.
