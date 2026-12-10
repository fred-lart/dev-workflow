---
name: bug
description: Fix a defect or regression: reproduce, diagnose, failing test first, risk-adaptive. Not for new behavior presented as a bug (/feature).
argument-hint: "[--light|--standard|--full] [--refine] <ticket or description>"
disable-model-invocation: true
---

# /bug

Type `bug`. Run the [workflow engine](../workflow-engine/SKILL.md). Arguments: `$ARGUMENTS`.

Research:
1. Ticket ([ticket intake](../workflow-engine/references/ticket-intake.md)): observed, expected, environment, frequency. Expected behavior unclear → offer `refine --light` (runs only if wanted).
2. Reproduce. Cannot → stop and ask; never fix what you cannot reproduce.
3. Diagnose the root cause (`search-first` retrieval loop, `fact-finder`); state cause vs symptom.
4. Failing test for the reported reason: the first RED of development.
5. Re-score: cause in shared code or several components escalates.

Acceptance: defect gone, neighbors still work; proofs show before and after.
