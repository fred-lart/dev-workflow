# Phase: Performance regression gate

*Skeleton. Tool selection is pending (candidates: k6, React Profiler, Playwright, Chrome DevTools MCP). Position: after reviews and acceptance validation, before proof generation.*

## Applicability

Active when the change touches an API, an SQL query or rendering. Skip it, and say so, for changes that cannot affect runtime behavior.

## Method

1. **Baseline** was captured during planning on the unmodified revision. If missing, capture it now from the base revision.
2. **Measure** the modified revision under equivalent conditions: same environment, same data, same scenarios.
3. **Repeat** measurements enough times to reduce noise, and report median plus spread, not a single run.
4. **Compare** against the project's performance budgets. If none exist, define them in the plan and get them approved.
5. **Explain** each regression. An increase in resource use needs a justification tied to a requirement.
6. **Fix** unjustified regressions, then rerun the affected quality gates and this gate.

## Measurements

| Area | Measure |
|------|---------|
| Backend | Response time median, P95, P99; throughput; CPU; memory; SQL query count; N+1 queries; external service calls |
| Frontend | React render counts; unnecessary renders; rendering duration; main-thread long tasks; CPU; memory; UI responsiveness |
| Network | HTTP request count; duplicate or unnecessary requests; request duration; transferred data volume; request loops |

Select only the areas relevant to the Impact Map.

## Output

A before-and-after table per scenario with the budget and a verdict (pass, justified, fail). It is included in the delivery proofs, tied to the exact code revision.
