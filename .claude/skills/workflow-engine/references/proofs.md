# Proofs

After the performance gate. Reproducible, tied to the revision (A-04), before/after under the same environment and data, masked (N-05), scenarios chosen from the Impact Map, sized to the preset.

| Proof | When |
|-------|------|
| Before/after screenshots + visual diff | UI changed |
| HTTP response comparison | BFF API changed |
| Journey recording | A relevant journey changed |
| Sonar report; RED/GREEN evidence; unit, functional, integration, E2E results; traceability matrix | Always |
| Mutation report | Mutation active |
| Decision coverage matrix | Decision matrix active |
| Performance before/after | Performance gate active |

1. List required proofs (design `## Required proofs`, active controls, Impact Map).
2. Capture before (base revision) and after; generate comparisons.
3. Mask, re-check.
4. Store in the workspace `proofs/` with an index: proof → AC → revision.
5. Report any proof not produced and why. Never reuse or invent one (N-12).

After review feedback: regenerate only affected proofs; mark old ones superseded. Reviewers see proofs only through the [evidence pack](evidence-pack.md).
