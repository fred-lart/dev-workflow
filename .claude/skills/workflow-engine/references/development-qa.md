# Phase: Development and quality assurance

## Orchestration

- Small change: implement in the main conversation, following the `tdd-workflow` skill.
- Larger change: delegate steps to the `tdd-guide` agent or to subagents, one owner per file or component. Two agents never edit the same file at the same time.
- Claude Code Agent Teams: not used until compatibility is verified *(pending)*.
- Use the project's existing build, test and lint commands.

## TDD cycle (per task group in `tasks.md`)

Work through the groups of the OpenSpec change's `tasks.md` in order. Delegated work is handed out by group.

1. **RED**: write the test named in the task and run it. Confirm it fails **for the reason the task states**, not a typo or a missing import; no production code before that (N-11). Save the output under the task number, then tick the box.
2. **GREEN**: write the minimum code to pass. Run the same test target. Save the output, then tick the box.
3. **REFACTOR** *(if listed)*: improve structure with all tests passing. Run them again, save, tick.

For a bug, the failing test written during research is the first RED. No checkpoint commits: progress is the ticked boxes, proof is the saved output. If the work departs from a task, edit `tasks.md` first; a change of scope or approach stops for renewed approval.

## Test levels

Follow the pyramid in [test-strategy](test-strategy.md) (A-08): unit for logic (parameterized from the decision matrix), **BFF functional tests over HTTP with WireMock** for every endpoint added or modified, webapp integration against the BFF contract, E2E only for the Impact Map's journeys. Never call real downstream services (N-17). If the project has no WireMock setup, stop and ask the developer.

## Quality gates

Run through the project's tooling; skip a check the project's hooks or CI already run.

- **Sonar** *(always)*: 100% of new testable lines and conditions (where the results come from: [sonar](sonar.md)); exhaustive feasible combinations for critical business decisions. Each exception is documented and justified. Coverage is not proof of correctness.
- **Mutation testing** *(if active)*: at least 95% on the changed code, no unjustified survivor in critical logic. Check that a deliberately introduced regression is caught, then restore the original code and rerun the tests.

## Reviews

1. The orchestrator collects the inputs: the diff, the list of changed files, and for the security review the output of the approved analysis commands (dependency audit through the internal registry, security lint).
2. It passes them to `code-reviewer` *(always)* and `security-reviewer` *(if active)*. Both are read-only and have no shell.
3. Critical and high findings block until fixed, or until the developer approves a recorded exception.
4. Fixes are made by the implementer, never by a reviewer (N-13). Then only the affected checks run again.

## Output

Per step: RED and GREEN evidence, gate results, findings and how each was resolved.
