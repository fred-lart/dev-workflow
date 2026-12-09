---
name: bug
description: Fix a defect with a reproduce, diagnose, test-first workflow adapted to the risk. Use for bugs and regressions. Not for new behavior presented as a bug (/feature).
argument-hint: "[--light|--standard|--full] [--refine] <ticket or description>"
disable-model-invocation: true
---

# /bug

Type of work: **bug**. Run the [workflow engine](../workflow-engine/SKILL.md) with this starting point.

Arguments: `$ARGUMENTS`

## Research

1. **Ticket** ([ticket intake](../workflow-engine/references/ticket-intake.md)): observed behavior, expected behavior, environment, frequency. If the expected behavior is unclear, offer to run the `refine` skill at light depth first; run it only if the developer wants it (or passed `--refine`).
2. **Reproduce** the defect. If it cannot be reproduced, stop and ask the developer for more information. Do not fix what you cannot reproduce.
3. **Diagnose the root cause** with `iterative-retrieval`. State the cause and how it differs from the symptom.
4. **Capture it in a failing test** (RED) that fails for the reported reason. This test is the first RED of the development phase.
5. **Re-score the risk** now that the cause is known: a cause in shared code or across components escalates.

Then continue with planning. The fix itself happens in the development phase.

## Acceptance

The defect no longer occurs, and neighboring cases still work (non-regression tests). Proofs show the behavior before and after.
