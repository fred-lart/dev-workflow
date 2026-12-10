# MR composition (`/mr-compose`)

The OpenSpec change is the reference: link and summarize, never copy. Add what it cannot hold: results, proofs, indicators. GLab to verify in the target environment.

| Section | Light | Standard | Full |
|---------|:-----:|:--------:|:----:|
| Business summary | ✓ | ✓ | ✓ |
| Before/after (screenshots if relevant) | ✓ | ✓ | ✓ |
| Test results, short checklist | ✓ | ✓ | ✓ |
| Impact Map (confirmed/potential) | | ✓ | ✓ |
| Traceability matrix | | ✓ | ✓ |
| Quality indicators (Sonar, mutation, reviews) | | ✓ | ✓ |
| Technical summary: approaches, decisions, reasons | | | ✓ |
| Mermaid diagrams of changed flows | | | ✓ |
| Performance comparison | | | ✓ |
| Disabled controls and exceptions, with reasons | ✓ | ✓ | ✓ |
| Developer checklist (Definition of Done) | ✓ | ✓ | ✓ |
| Reviewer checklist, unchecked (N-09) | ✓ | ✓ | ✓ |
| Links: OpenSpec folder, ticket, evidence pack (no local paths) | ✓ | ✓ | ✓ |

Every claim links to a proof or is marked as an assumption; manual criteria marked *requires manual verification*.

1. Gather the OpenSpec change, traceability, proofs, gate results.
2. Compose; show the draft; wait (N-04).
3. Create the MR with GLab on the intended branch and target.
4. Post the [evidence pack](evidence-pack.md) after its own approval; link it.
5. Return the MR link.

After review feedback: update for the new revision, new evidence pack, keep human validations, flag those the change may invalidate.
