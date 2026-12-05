# Phase: Development and quality assurance

*Skeleton. ECC Orchestrate, TDD Workflow and reviewer agents are used only once audited and pinned.*

## Orchestration

- Use the main conversation for small changes. Use subagents, or Agent Teams for large ones *(compatibility pending verification)*.
- Never let two agents modify the same file at the same time. Split work by file or component.
- Reuse the project's existing build, test and lint tooling.

## TDD cycle

For each step of the plan:

1. **RED**: write the tests. Run them and confirm they fail **for the expected reason** (not a typo or missing import). Keep the output as evidence.
2. **GREEN**: write the minimum code to pass. Run the tests and keep the output.
3. **REFACTOR**: improve structure with all tests passing. Rerun after the refactor.

## Test levels

- Unit: exhaustive on decision logic; use parameterized tests driven by the decision matrix.
- Integration: component interactions.
- E2E: only the relevant user journeys from the Impact Map.
- Do not repeat at a higher level what a lower level already proves.

## Quality gates

Run through the project's existing tooling and avoid duplicate checks.

- **Sonar**: 100% coverage of new testable lines and conditions. Exhaustive combinations for critical business decisions. Document and justify exceptions. Coverage is not proof of correctness.
- **Mutation testing** *(if active)*: target 95% on the changed code, no unjustified survivors in critical logic. Confirm that a deliberately introduced regression is caught, then restore the original code and rerun the tests.

## Reviews

- Run the code review and security review *(if active)* with agents independent from the implementation.
- Reviewers are read-only and have no shell. The orchestrator runs the approved analysis commands (diff, dependency audit through the internal registry, security lint) and passes the output in the reviewer's prompt. Reviewers never fix their own findings.
- Block on unresolved critical and high findings unless the developer approves an explicit exception.
- After fixes, rerun only the affected checks.

## Output

Per step: RED and GREEN evidence, gate results, review findings and their resolution.
