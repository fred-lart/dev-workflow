# Test strategy

Stack: React webapp (Vitest + Testing Library), Node.js BFF (Mocha), downstream services stubbed with WireMock. Rules A-08, N-17. Planned in design `## Testing strategy` and `tasks.md`; checked by `acceptance-verifier`.

| Level | Proves | Doubles | Required |
|-------|--------|---------|----------|
| Unit | Logic: rules, mapping, validation, components, hooks | In-process (`vi.mock`, Sinon) | Every branch of new logic |
| BFF functional | BFF over HTTP: routes, validation, downstream mapping, errors, status, headers | WireMock for every downstream service; no stubs of BFF code | Minimum below, per endpoint added/modified |
| Webapp integration | Screens with data fetching against the BFF contract | BFF mocked at HTTP level, real response shape | Screen flows touched |
| E2E | Journeys across webapp and BFF | Project's E2E setup | Impact Map journeys only |

Each check at the lowest level that proves it; no re-proving higher up.

## BFF functional minimum (per endpoint added or modified)

1. Happy path per scenario through the endpoint: assert status, body, relevant headers.
2. Downstream calls asserted from WireMock's request journal (method, path, key fields).
3. Per downstream dependency added or changed: a 5xx, and a timeout (`fixedDelayMilliseconds` beyond the BFF timeout) or malformed body if handled; assert the BFF's answer.
4. Invalid input (if validated): answered without a downstream call (journal count 0).
5. After each test: no unmatched requests.

Waivers: developer only, recorded, shown in the MR (N-14).

## WireMock

Use the project's setup: image/port in `docker-compose*.yml` or CI `services:`, functional script (e.g. `test:functional`), mappings folder, reset helper. None → stop and ask (N-03, N-17); never pull an image or point tests at real services.

- Stubs: project mapping files or `POST /__admin/mappings` in setup; realistic bodies from existing fixtures.
- Reset between tests: `POST /__admin/reset` or project helper.
- Verify: `POST /__admin/requests/count` or `/__admin/requests/find`; unmatched: `GET /__admin/requests/unmatched`.
- Functional RED must reach the BFF; connection refused or WireMock down is not RED.

## In the plan

design `## Testing strategy`: one row per scenario with its level(s), plus a table per endpoint touched: downstream calls verified, failure cases, validation. `tasks.md`: `FUNC RED`/`GREEN` tasks after the unit tasks of the same group, naming the stubs.

Missing required test → criterion *not proven* → blocks delivery unless waived.
