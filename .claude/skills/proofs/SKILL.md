---
name: proofs
description: Generate or regenerate the delivery proofs for the current run (screenshots, response comparisons, test and quality reports, performance comparison), tied to the exact code revision. Use before composing a merge request or after review changes.
argument-hint: "[ticket-id]"
disable-model-invocation: true
---

# /proofs

Run the [proof generation phase](../workflow-engine/references/proofs.md) for the run in the local workspace (`~/.dev-workflow/<project>/<ticket-id>/`), using the active controls in its `record.md`. Follow the rules of the [workflow engine](../workflow-engine/SKILL.md).

Arguments: `$ARGUMENTS`

- Without a workspace for this ticket, ask which ticket the proofs are for.
- After review changes, regenerate only the affected proofs and mark the old ones as superseded.
- Report every required proof that could not be produced, and why. Never reuse a proof from another revision (N-12).
