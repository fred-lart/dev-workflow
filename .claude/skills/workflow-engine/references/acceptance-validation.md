# Acceptance validation

After reviews, before the performance gate. Writes `traceability.md` (template) in the workspace.

| Type | Criteria |
|------|----------|
| `feature` | Every AC |
| `bug` | Defect gone; neighboring cases work |
| `task` | Behavior unchanged (non-regression tests) |

1. AC IDs from the ticket (AC-01…) never change, even if criteria are split or reordered.
2. Trace each AC: requirement, implementation, tests, proof.
3. Run `acceptance-verifier` (fresh context) with: criteria, OpenSpec change, diff, BFF endpoints touched, test results with revision. It cannot run tests.
4. Every automated validation has evidence tied to the revision (A-04).
5. Gaps: AC without implementation or test; tests missing from the level matrix or BFF functional minimum; diff changes no AC explains (report, never drop or accept silently).
6. Non-automatable AC: *requires manual verification*, with how.

Statuses: verified / failed / not proven / manual. Never verified without evidence (N-12); never a manual check on someone's behalf (N-09). Failed or not proven → back to development; rerun affected checks.
