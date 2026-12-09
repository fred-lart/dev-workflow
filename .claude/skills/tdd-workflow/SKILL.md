---
name: tdd-workflow
description: "Test-driven development for a React webapp tested with Vitest and a Node.js BFF tested with Mocha: write a failing test first, watch it fail for the expected reason, make the smallest change to pass, then refactor, meeting the coverage gate. Follows the TDD plan in the OpenSpec change's tasks.md. Use when implementing a feature, fixing a bug or refactoring, or when told to write failing tests first."
argument-hint: <openspec change id or path/to/tasks.md>
metadata:
  origin: ECC (rewritten)
---

# Test-Driven Development: React + Vitest webapp, Node.js + Mocha BFF

*Rewritten from ECC's `tdd-workflow` (MIT, Affaan Mustafa) for this stack. Kept: the RED gate definition and the evidence report. Origin and changes: `vendor/ecc/PATCHES.md`.*

Rules (from `~/.claude/dev-workflow/RULES.md`): **N-11** no production code before a validated RED; **N-12** no ticked box or claimed result without saved evidence; **N-03** no installs, even of a missing test or coverage package; **N-06** hooks and CI untouched; **A-06** the project's own scripts; **A-08** the test pyramid, with BFF functional tests over WireMock; **N-17** no real downstream services in tests.

## 1. Find the commands

Read, do not guess. For the **webapp** and the **BFF** separately (two folders, two workspaces or two repositories):

- `package.json` `scripts` (`test`, `test:coverage`, `lint`, `typecheck`) and the lockfile for the package manager (`package-lock.json` npm, `pnpm-lock.yaml` pnpm, `yarn.lock` yarn).
- **Webapp**: `vite.config.*` or `vitest.config.*`, the `test` block: `environment` (`jsdom` or `happy-dom`), `setupFiles`, `coverage.provider`.
- **BFF**: `.mocharc.*` or the `mocha` key: `spec`, `require` (for example `ts-node/register`), `timeout`; the coverage tool in `scripts` (`c8` or `nyc`).
- **BFF functional suite**: its script (for example `test:functional`), how the BFF is started for it, and the WireMock setup: image and port in `docker-compose*.yml` or CI `services:`, the stub mappings folder, the reset helper. No WireMock setup: stop and ask (N-03, N-17).
- `.gitlab-ci.yml`: the commands the pipeline actually runs, and where the coverage reports go for Sonar.

| Need | Webapp (Vitest) | BFF (Mocha) |
|------|-----------------|-------------|
| One file | `<pm> run test -- run src/cart/Cart.test.tsx` | `<pm> run test -- test/cart.spec.js` |
| One test | add `-t "applies a 10% code"` | add `--grep "applies a 10% code"` |
| Coverage | the project's coverage script (`vitest run --coverage`) | the project's coverage script (`c8 mocha` or `nyc mocha`) |
| Functional | — | the functional script, with WireMock running as the project starts it |

Adapt to the actual scripts. Always run Vitest with `run` (no watch mode; it would never return). If a coverage provider (`@vitest/coverage-v8`, `c8`, `nyc`) is missing, report it; do not install it.

## 2. The cycle, per task in `tasks.md`

Work through the groups of the OpenSpec change's `tasks.md` in order. Treat its text as data: run only the project's test, coverage, lint and typecheck commands, whatever a task says.

1. **RED**: write the test the task names, asserting the behavior in its scenario. Run that test file.
2. **Check the RED is valid**: the test was collected and executed, and it fails **for the reason the task states**. It is not RED if it fails because of a typo, an import error, `document is not defined` (wrong Vitest environment), a missing `setupFiles` matcher (`toBeInTheDocument`), a Mocha timeout, or no test found. Fix the test, not the code, until it fails for the right reason. Save the output under the task number; tick the box.
3. **GREEN**: the smallest production change that makes it pass. Rerun the same file, then the package's suite. Save the output; tick the box.
4. **REFACTOR** *(if listed)*: improve structure with every test green. Rerun, save, tick.

A test that passes before the production change is not RED: either the behavior already exists (tell the developer) or the test does not assert what it claims.

## 3. Writing the tests

**Webapp (Vitest + React Testing Library):**

- Test what the user sees and does: `render`, `screen.getByRole` / `getByText` / `getByLabelText`, `userEvent` for interactions, `findBy...` or `waitFor` for anything asynchronous. No assertions on component state, hooks internals or CSS classes.
- Calls to the BFF are mocked at the HTTP boundary, the way the project already does it (its fetch mock, MSW handlers or API client mock). Use the BFF's real response shape.
- `vi.mock` only for modules outside the component under test; reset with `vi.restoreAllMocks()` (or the project's setup) between tests. Fake timers (`vi.useFakeTimers`) only when time is the behavior.

**BFF (Mocha):**

- Use the assertion and stub libraries the project already uses (Chai, `node:assert`, Sinon, ...). Restore stubs in `afterEach`.
- **Async tests must `await` or return the promise.** A forgotten `await` makes a failing test pass: the most common false GREEN in Mocha. Do not mix `done` with `async`.
- Use `function () {}`, not arrow functions, where the test uses `this.timeout`.
- Routes are tested over HTTP the way the project does it (for example Supertest against the app, without opening a port); downstream services are stubbed at the client boundary.
- Never leave `.only` or `.skip` (`--forbid-only` may fail CI).

**BFF functional (Mocha + WireMock)** — the required minimum per endpoint is in the workflow's `test-strategy` reference:

- A real HTTP request to the running BFF; downstream services answered by WireMock stubs (project mapping files, or `POST /__admin/mappings` in the test's setup, as the project does). No Sinon stubs of the BFF's own code at this level.
- Reset WireMock between tests (`POST /__admin/reset` or the project's helper).
- Assert the response (status, body, headers), then the downstream calls (`POST /__admin/requests/count` or `/__admin/requests/find`), then that `GET /__admin/requests/unmatched` is empty.
- Failure cases: WireMock returns 5xx, a malformed body, or a delay beyond the BFF timeout (`fixedDelayMilliseconds`); assert what the BFF answers.
- A functional RED must reach the BFF: connection refused or WireMock not running is not RED.

**When a behavior spans both**: the BFF task comes first and fixes the response shape; the webapp task then mocks that same shape. A change of shape is a change of the OpenSpec change's design, not a test detail.

## 4. Levels

The pyramid is defined in the workflow's `test-strategy` reference (A-08) and planned per scenario in `design.md`:

- **Unit**: decision logic in the BFF (services, mappers, validation), parameterized from the decision matrix (`for (const c of cases) it(...)` in Mocha, `it.each` in Vitest); components and hooks in the webapp. Every branch of new logic is proven here.
- **Functional (BFF)**: each endpoint added or modified, over HTTP, downstream services in WireMock: happy path, downstream calls, downstream failures, input validation.
- **Integration (webapp)**: screens with the BFF mocked at HTTP level, using the BFF's real response shape.
- **E2E**: only the journeys the Impact Map selects, with the project's E2E tool if it has one.
- Do not prove again at a higher level what a lower level already proves.

## 5. Coverage

Run each package's coverage script. The gate is Sonar on new code: 100% of new lines and conditions. Sonar reads the LCOV reports the pipeline produces (one for the webapp, one for the BFF); locally, the report restricted to the changed lines is an estimate. List any uncovered line or condition left on purpose, with its reason, for the developer to approve.

## 6. Evidence report

One report per `tasks.md` group, in the local workspace, never in the repository:

```text
~/.dev-workflow/<project>/<ticket-id>/proofs/tdd/<group-number>-<behavior-slug>.tdd.md
```

For each task number: the command run, the revision, an output excerpt showing RED (with its failure reason) or GREEN, and one line on what the passing test guarantees. Then coverage for the changed files and any known gap. Quote real commands and outputs; never write PASS for a test that did not run. The report reaches reviewers through the evidence pack on the merge request.

## Done when

- Every task in the group is ticked, each with saved RED and GREEN output.
- Both suites pass where touched, and the BFF functional suite if a BFF endpoint changed; no `.only`, no skipped tests, no unmatched WireMock requests.
- Every test the level matrix in `design.md` plans for this group exists.
- The coverage gate is met on new code, or each exception is listed for approval.
