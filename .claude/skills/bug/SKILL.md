---
name: bug
description: Fix a defect with a reproduce, diagnose, test-first workflow adapted to the risk. Use for bugs and regressions.
argument-hint: "[--light|--standard|--full] <ticket or description>"
disable-model-invocation: true
---

# /bug

Type of work: **bug**. Follow the [workflow engine](../workflow-engine/SKILL.md).

Arguments: `$ARGUMENTS`

## Starting point

1. Retrieve the ticket: observed behavior, expected behavior, environment.
2. **Reproduce** the defect. If it cannot be reproduced, stop and ask the developer.
3. **Diagnose the root cause.** State it explicitly and distinguish it from the symptom.
4. Write a failing test that captures the bug (RED). Verify it fails for the expected reason.
5. Implement the minimal fix (GREEN), then refactor if needed.
6. Add a non-regression test for neighboring cases.

## Notes

- Re-assess risk after diagnosis: a bug touching a shared API or several components escalates to a higher preset.
- Proofs focus on before-and-after behavior of the defect.
