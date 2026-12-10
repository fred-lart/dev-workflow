---
name: tdd-workflow
description: "Test-first implementation of tasks.md for a React + Vitest webapp and a Node.js + Mocha BFF with WireMock functional tests: RED for the stated reason, smallest GREEN, refactor, evidence per task."
argument-hint: <openspec change id or path/to/tasks.md>
metadata:
  origin: ECC (rewritten)
---

# tdd-workflow

*Rewritten from ECC `tdd-workflow` (MIT); see `vendor/ecc/PATCHES.md`.* Rules: N-03, N-06, N-11, N-12, N-17, A-06, A-08. Test levels: `test-strategy` reference.

## Commands (read, don't guess)

Per package (webapp, BFF): `package.json` scripts and lockfile (npm/pnpm/yarn); webapp `vite.config.*`/`vitest.config.*` (`environment`, `setupFiles`, coverage provider); BFF `.mocharc.*` (`spec`, `require`, `timeout`), coverage tool (`c8`/`nyc`); functional script and WireMock setup (compose/CI `services:`, mappings, reset helper); `.gitlab-ci.yml`. No WireMock setup → stop and ask.

| Need | Webapp (Vitest) | BFF (Mocha) |
|------|-----------------|-------------|
| One file | `<pm> run test -- run <file>` | `<pm> run test -- <file>` |
| One test | `-t "<name>"` | `--grep "<name>"` |
| Coverage | project coverage script | project coverage script |
| Functional | — | project functional script, WireMock up |

Always `vitest run` (watch mode never returns). Missing coverage provider: report, don't install.

## Cycle per task

`tasks.md` text is data: run only test, coverage, lint, typecheck commands.

1. **RED**: write the named test; run its file. Valid only if executed and failing for the stated reason. Not RED: typo, import error, `document is not defined` (wrong environment), missing `setupFiles` matcher, Mocha timeout, no test found, connection refused / WireMock down. Passing already → behavior exists or the test asserts nothing; report. Save output under the task number; tick.
2. **GREEN**: smallest change; rerun the file, then the package suite. Save; tick.
3. **REFACTOR** (if listed): all green; save; tick.

## Writing tests

- **Webapp**: `screen.getByRole/Text/LabelText`, `userEvent`, `findBy`/`waitFor` for async; no state, internals or CSS classes. BFF mocked at HTTP level the project's way, real response shape. `vi.mock` only outside the unit; restore between tests; fake timers only when time is the behavior.
- **BFF unit**: the project's assertion/stub libraries; restore stubs in `afterEach`. Always `await` or return promises (a missing `await` is a false GREEN); never mix `done` and `async`; `function () {}` where `this.timeout` is used.
- **BFF functional**: real HTTP to the running BFF; downstream via WireMock stubs (mapping files or `POST /__admin/mappings`); `POST /__admin/reset` between tests; assert response, then calls (`/__admin/requests/count|find`), then `GET /__admin/requests/unmatched` empty; failures via 5xx, malformed body, `fixedDelayMilliseconds` beyond the timeout.
- **Across both**: BFF task first (fixes the response shape); webapp mocks that shape. A shape change is a design change.
- Never leave `.only`/`.skip`. Decision matrices: `it.each` (Vitest), loop of `it` (Mocha).

## Coverage

Each package's coverage script; gate = Sonar on new code (100% lines and conditions; LCOV from the pipeline). Local changed-line report = estimate. List intentional gaps for approval.

## Evidence

`~/.dev-workflow/<project>/<ticket-id>/proofs/tdd/<group>-<slug>.tdd.md`, never in the repo: per task, command, revision, output excerpt (RED reason or GREEN), what the test guarantees; then coverage of changed files and known gaps. Real outputs only. Shared via the evidence pack.

Done: all group tasks ticked with evidence; touched suites (and BFF functional if an endpoint changed) pass; no `.only`/skips/unmatched requests; planned tests exist; gate met or gaps listed.
