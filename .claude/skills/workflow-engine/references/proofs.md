# Phase: Proof generation (`/proofs`)

*Runs after the performance gate, before the merge request is created. Tool selection for screenshots, diffs and recordings is pending (Playwright is a candidate).*

## Principles

- Evidence must be **reproducible** and tied to the **exact code revision** (commit hash recorded with each proof).
- Compare before and after under **equivalent environments and test data**.
- **Mask sensitive data** (personal data, tokens, internal URLs) before storing or embedding any proof.
- Use the **Impact Map** to select scenarios. Do not capture every page.
- Proofs are proportional to the active preset.

## Proof catalogue

| Proof | When |
|-------|------|
| Before-and-after screenshots of affected pages | The change affects the UI |
| Visual difference highlighting | Screenshots are produced |
| HTTP response comparison (screenshot or captured payload) | The change affects an API |
| User journey recording | A relevant journey changed |
| Sonar report | Always |
| Mutation testing report | Mutation testing is active |
| Business decision coverage matrix | Decision matrix is active |
| RED/GREEN evidence | Always (test output from the TDD cycle) |
| Unit, integration and E2E results | Always |
| Before-and-after performance comparison | Performance gate is active |
| Acceptance criteria traceability matrix | Always (from acceptance validation) |

## Procedure

1. List the required proofs from the plan, the active controls and the Impact Map.
2. Capture the **before** state from the base revision, then the **after** state from the modified revision.
3. Generate comparisons (visual diff, response diff, performance table).
4. Mask sensitive data and re-check the result.
5. Store proofs in `proofs/` in the local workspace, with an index linking each proof to its criterion ID and its revision.
6. Report any required proof that could not be produced and why. Never fabricate or reuse a proof from another revision.

## After review feedback

Regenerate only the proofs affected by the new changes, record the new revision, and keep the old ones marked as superseded.

## Sharing with reviewers

Proofs never go into git. Reviewers see them through the [evidence pack](evidence-pack.md) posted on the merge request, after masking and the developer's approval.
