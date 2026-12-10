---
name: mr-compose
description: Compose the merge request from the OpenSpec change, traceability and proofs; create it and post the evidence pack after approval.
argument-hint: "[ticket-id]"
disable-model-invocation: true
---

# /mr-compose

Run [mr-composer](../workflow-engine/references/mr-composer.md) for the ticket's workspace, then the [evidence pack](../workflow-engine/references/evidence-pack.md). Arguments: `$ARGUMENTS`.
