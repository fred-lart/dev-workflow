# Test strategy: the pyramid

*For a React webapp (Vitest) and a Node.js BFF (Mocha) whose downstream services are stubbed with WireMock in functional tests. Planned in `design.md` and `tasks.md`, written with the `tdd-workflow` skill, and checked by the `acceptance-verifier` agent. Rules A-08 and N-17.*

## Levels

| Level | What it proves | Where | Doubles | How many |
|-------|----------------|-------|---------|----------|
| **Unit** | Decision logic: rules, mapping, validation, formatting, component rendering and interaction | Webapp: Vitest + React Testing Library. BFF: Mocha | Anything outside the unit (in-process stubs, `vi.mock`, Sinon) | Most tests. Every branch of new logic |
| **Functional** | The BFF as a running HTTP service: routes, validation, mapping of downstream responses, error handling, headers, status codes | BFF, Mocha, its functional suite | **WireMock** for every downstream service. No in-process stubs of the BFF's own code | At least the minimum below, per endpoint touched |
| **Integration (webapp)** | A screen with its data fetching and state, against the BFF's contract | Vitest + React Testing Library | The BFF mocked at HTTP level with its real response shape | One per screen flow touched |
| **E2E** | A user journey across webapp and BFF | The project's E2E tool, if it has one | WireMock for services behind the BFF, if the project's E2E setup uses it | Only the journeys the Impact Map selects |

**Push each check to the lowest level that can prove it.** A branch of logic is proven by a unit test, not by a functional or E2E test. A functional test proves the BFF wires that logic to HTTP and to its downstream services correctly.

## Functional tests with WireMock: required minimum

For **every BFF endpoint the change adds or modifies**:

1. **Happy path**: one functional test per spec scenario that goes through the endpoint: real HTTP request to the BFF, downstream responses from WireMock stubs, assertions on status, body and relevant headers.
2. **Downstream verification**: assert that the BFF called each downstream service as expected (method, path, key headers or body fields), with WireMock's request journal.
3. **Downstream failures**: for each downstream dependency the change adds or whose use it changes, at least one test where WireMock returns an error (5xx), and one where it is slow beyond the BFF's timeout (`fixedDelayMilliseconds`) or returns a malformed body, when the BFF handles that case. Assert what the BFF returns to the webapp.
4. **Input validation**: one test with invalid input, when the endpoint validates input, asserting the BFF answers without calling downstream (request journal empty for that stub).
5. **No unmatched requests**: after each test, WireMock's unmatched requests are empty. A request with no stub means the test does not cover what the BFF really does.

The developer may waive an item for a given endpoint with a reason; the waiver is recorded in the run record and shown in the merge request (N-14).

## WireMock in practice

Follow the project's existing setup. Read it before planning: `docker-compose*.yml` or CI `services:` (the WireMock image and port), the functional test script (for example `test:functional` in `package.json`), the folder of stub mappings (`mappings/`, `__files/`), and how tests reset WireMock.

- **Stubs**: in the project's mapping files, or created per test through the admin API (`POST /__admin/mappings`), as the project already does. Use realistic response bodies matching the downstream contract; reuse existing fixtures.
- **Isolation**: reset between tests (`POST /__admin/reset`, or the project's helper) so no stub or journal leaks into the next test.
- **Verification**: `POST /__admin/requests/count` or `/__admin/requests/find` with a request pattern; unmatched requests from `GET /__admin/requests/unmatched`.
- **RED for a functional test**: the BFF and WireMock are up, the test reaches the BFF and fails for the reason the task states (wrong status, missing field, downstream not called). Connection refused, WireMock not running or a missing stub for an unrelated call is not RED.

If the project has **no WireMock setup**, stop and tell the developer: adding it (image, dependency, scripts, CI service) is a new dependency and needs approval (N-03). Do not pull an image or install a client library yourself, and never point tests at real downstream services instead (N-17).

## In the plan

- **`design.md` → Testing strategy**: a level matrix, one row per spec scenario: unit, functional, webapp integration, E2E, and for functional rows the WireMock stubs needed (service, endpoint, success and failure responses).
- **`tasks.md`**: functional tests are tasks like any other, in the group of the behavior they prove, after its unit tasks:

  ```markdown
  - [ ] 3.3 FUNC RED: add `orders.func.spec.js › 502 when pricing service fails` with WireMock stub `POST /pricing` → 500; verify: fails because the BFF returns 500 instead of 502
  - [ ] 3.4 GREEN: map pricing errors to 502 in the orders route; verify: same test passes, no unmatched WireMock requests
  ```

- Before presenting the OpenSpec change for approval, check the plan against the **required minimum** above and the level rules. Report any gap with the plan instead of hiding it.

## Checked independently

The `acceptance-verifier` agent checks, for each scenario, that the test at the planned level exists and passed, and for each BFF endpoint touched, that the required functional tests exist. A missing one makes the criterion **not proven**, which blocks delivery like a failed criterion until it is added or waived by the developer.
