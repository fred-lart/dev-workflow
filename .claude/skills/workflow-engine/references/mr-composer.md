# Phase: Merge request composition (`/mr-compose`)

*Will reuse the composition engine of the Living Specification page (pending implementation). Merge requests are created through GLab; its availability and permissions are to be verified in the target environment.*

## Goal

Turn the OpenSpec change and the development results into a clear, verifiable delivery dossier for a human reviewer. The OpenSpec change in the repository is the reference: link to it, summarize it, and add what it cannot hold (results, proofs, indicators). Do not copy it. Size the description to the active preset.

## Sections

| Section | Content |
|---------|---------|
| Business summary | A few sentences on what changes and why |
| Before and after | Behavior before and after, with screenshots when relevant |
| Diagrams | Mermaid diagrams of the flow or decisions that changed |
| Impact Map | Affected pages, components, APIs and dependencies, marking confirmed vs potential |
| Technical summary | Approaches considered and the one picked, then the other architectural and technical decisions, with the reason for each |
| Proofs | Functional and technical proofs, each linked and tied to the revision |
| Quality and performance | Coverage, mutation score, review results, performance comparison |
| Traceability | Acceptance criteria matrix: criterion, implementation, tests, proof, status |
| Developer checklist | Definition of Done, filled in by the developer |
| Reviewer checklist | Separate list for the human reviewer, left unchecked |
| Links | The OpenSpec change folder in the repository, the original ticket, and the evidence pack comment (local workspace paths are never shown) |

## Rules

- **Lightweight**: short summary, before and after, test results and a short checklist.
- **Standard**: adds the impact map, traceability matrix and quality indicators.
- **Comprehensive**: all sections, including architectural decisions and the performance comparison.
- The reviewer checklist is never pre-checked. Human validations are never recorded on a reviewer's behalf (N-09).
- Every claim in the description links to a proof or states that it is an assumption.
- Mark manual criteria as *requires manual verification*.

## Procedure

1. Gather the specification, plan, traceability matrix, proofs and quality results.
2. Compose the description from the sections above.
3. Show the draft to the developer before creating anything.
4. After approval, create the merge request with GLab, on the intended branch and target.
5. Post the [evidence pack](evidence-pack.md) as a dedicated comment, after the developer approves its masked content, and link it from the description.
6. Return the merge request link.

## After review feedback

Update the description for the new revision, regenerate affected sections, post a new evidence pack for the new revision (the earlier one is marked superseded), keep human validations, and flag any validation invalidated by the new changes.
