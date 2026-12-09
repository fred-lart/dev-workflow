---
name: mr-compose
description: Compose the merge request description from the specification, plan, traceability matrix and proofs of the current run, show the draft, then create the merge request through GLab after approval. Use when the work is ready for human review.
argument-hint: "[ticket-id]"
disable-model-invocation: true
---

# /mr-compose

Run the [merge request composition phase](../workflow-engine/references/mr-composer.md) for the run in the local workspace (`~/.dev-workflow/<project>/<ticket-id>/`). Follow the invariants of the [workflow engine](../workflow-engine/SKILL.md).

Arguments: `$ARGUMENTS`

- The OpenSpec change is the reference for reviewers: link to it and summarize it, never copy it.
- Size the description to the active controls.
- List disabled controls and approved exceptions, with their reasons.
- Show the draft and wait for approval before creating anything.
- Leave the reviewer checklist unchecked.
- After the merge request exists, post the [evidence pack](../workflow-engine/references/evidence-pack.md): show the masked content first, post only after approval.
