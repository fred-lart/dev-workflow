---
name: proofs
description: Generate or regenerate delivery proofs for the current ticket, tied to the code revision.
argument-hint: "[ticket-id]"
disable-model-invocation: true
---

# /proofs

Run [proofs](../workflow-engine/references/proofs.md) for the ticket's workspace (`~/.dev-workflow/<project>/<ticket-id>/`), with the controls in its `record.md`. No workspace → ask which ticket. Arguments: `$ARGUMENTS`.
