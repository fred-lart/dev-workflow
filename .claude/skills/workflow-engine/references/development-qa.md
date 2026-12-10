# Development and QA

- Small change: main conversation with `tdd-workflow`. Larger: `tdd-guide` per `tasks.md` group, one owner per file. Agent Teams: not until verified.
- Cycle per `tasks.md` task: RED (fails for the stated reason, N-11) → save → tick → GREEN → save → tick → REFACTOR if listed. Bug: the research reproducer is the first RED. Departing from a task: edit `tasks.md` first; scope/approach change stops for approval.
- Test levels: [test-strategy](test-strategy.md) (A-08, N-17).

## Gates (project tooling; skip what hooks/CI run, A-06)

- **Sonar** (always): 100% of new lines and conditions; exhaustive feasible combinations for critical decisions; exceptions justified and approved. Source: [sonar](sonar.md).
- **Mutation** (if active): ≥95% on changed code, no unjustified survivor in critical logic. Check an injected regression is caught, then restore and rerun.

## Reviews

1. Collect the diff, changed files, and for security the approved analysis outputs (dependency audit via internal registry, security lint).
2. Pass them to `code-reviewer` (always) and `security-reviewer` (if active).
3. Critical/high findings block until fixed or excepted (N-16).
4. The implementer fixes (N-13); rerun only affected checks.

Output per task: RED/GREEN evidence, gate results, findings and resolutions.
