# Phase: Acceptance criteria validation

*Runs after the reviews, before the performance gate. Writes `traceability.md` (from `~/.claude/dev-workflow/templates/ticket/traceability.md`) in the local workspace; the matrix goes into the merge request.*

## Applicability

- **Feature**: validate every acceptance criterion of the ticket.
- **Bug**: the criterion is "the reported behavior no longer occurs and neighboring cases still work".
- **Task**: the criterion is "behavior is unchanged", backed by the non-regression tests.

## Steps

1. **Extract** the criteria from the original ticket. Assign stable identifiers (AC-01, AC-02, ...) that never change afterward, even if criteria are reordered or split.
2. **Trace** each criterion through the chain: ticket, specification, implementation (files), tests, proofs. Record it in a traceability matrix.
3. **Verify independently**: run the `acceptance-verifier` agent (read-only, fresh context, did not implement the change). Give it the criteria, the OpenSpec change, the diff and the test results with their revision; it has no shell, so it cannot rerun tests itself. Check each one against the running behavior or the test results, not against the implementer's summary.
4. **Require evidence** for every automated validation: test name and result, command output, or screenshot, tied to the code revision.
5. **Detect gaps**: criteria with no implementation or no test, tests missing from the level matrix or the BFF functional minimum ([test-strategy](test-strategy.md)), and changes in the diff that no criterion explains (unintended scope).
6. **Flag manual criteria**: criteria that cannot be verified automatically are listed explicitly as *requires manual verification*, with how to verify them.

## Traceability matrix

| ID | Criterion | Spec | Implementation | Tests | Proof | Status |
|----|-----------|------|----------------|-------|-------|--------|
| AC-01 | ... | ... | `path/file` | `test name` | link | verified / failed / manual |

## Rules

- Never mark a criterion verified without evidence (N-12).
- Never mark human approval or a manual check as completed on behalf of a reviewer (N-09).
- Report unintended scope to the developer. Do not remove or accept it silently.
- A failed or missing criterion returns to development, then affected checks rerun.
