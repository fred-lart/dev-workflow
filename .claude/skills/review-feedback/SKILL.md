---
name: review-feedback
description: Process human reviewer comments on a GitLab merge request, apply approved corrections, rerun affected checks, regenerate proofs and prepare reply drafts. Use after a merge request has received review comments.
argument-hint: "<merge request number or link>"
disable-model-invocation: true
---

# /review-feedback

Follow the [review feedback phase](../workflow-engine/references/review-feedback.md) and the rules of the [workflow engine](../workflow-engine/SKILL.md).

Arguments: `$ARGUMENTS`

## Reminders

- Analyze comments from real human reviewers only.
- Show the analysis and wait for the developer's go-ahead before changing code.
- Never post replies, resolve discussions or record approvals without explicit authorization (N-04, N-09).
- Preserve human validations and flag the ones invalidated by new changes.
- When feedback has been validated, consolidate lessons as described in [continuous learning](../workflow-engine/references/continuous-learning.md).
