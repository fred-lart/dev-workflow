---
name: task
description: Carry out a technical task such as refactoring, dependency upgrade, configuration change or tech debt, with a non-regression focus. Use when there is no new business behavior. Not for anything that changes behavior (/feature).
argument-hint: "[--light|--standard|--full] [--refine] <ticket or description>"
disable-model-invocation: true
---

# /task

Type of work: **task**. Run the [workflow engine](../workflow-engine/SKILL.md) with this starting point.

Arguments: `$ARGUMENTS`

## Research

1. **Ticket** ([ticket intake](../workflow-engine/references/ticket-intake.md)): the goal, and what must **not** change. If either is unclear, offer to run the `refine` skill at light depth first; run it only if the developer wants it (or passed `--refine`).
2. **Scope**: affected code, and non-regression risks; build the [Impact Map](../workflow-engine/references/impact-map.md) when it is active.
3. **Coverage check** on the affected code. If it is insufficient, plan characterization tests that pin the current behavior before any change.
4. **Score the risk** and resolve the controls.

Then continue with planning.

## Rules

- No business acceptance criteria are needed. Behavior stays identical unless the ticket says otherwise.
- A dependency upgrade or a new dependency needs human approval and comes from the approved internal registry. The security review is triggered.
- The performance gate runs if the change can affect runtime behavior.
