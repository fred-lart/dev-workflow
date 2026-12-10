# Impact Map

Active for standard/full or scope ≥2. Built in research; drives E2E journeys, proofs, performance scenarios and review focus. Use Grep/Glob/Read; delegate wide searches to `fact-finder`.

Per AC, trace outward:
1. Entry points: pages, routes, BFF endpoints, jobs, events.
2. Change points: components, modules, functions to change.
3. Callers, outward until nothing depends on the changed behavior.
4. Shared state and contracts: data models, caches, API schemas, flags, config, translations.
5. Outside the repo: downstream services (these get WireMock stubs), other repos, teams.

Status: **confirmed** (traced, `path:line`) or **potential** (name, dynamic dispatch, config, shared table; say what would confirm it). A potential impact on payment, auth or personal data counts as confirmed for risk.

Output `<ticket-id>/impact-map.md` (template): area, item, why, source, status, covered by (AC/test/proof). Empty "covered by" = a gap to resolve in planning. Summary goes to proposal `## Impact`. An unexpected dependency raises scope (re-score).
