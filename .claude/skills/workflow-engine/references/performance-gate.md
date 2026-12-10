# Performance gate

Active when the change touches an API, SQL or rendering; otherwise skip and say so. After acceptance, before proofs.

1. Baseline from planning (unmodified revision); missing → capture from the base revision.
2. Measure the modified revision under the same environment, data and scenarios; repeat; report median and spread.
3. Compare to budgets; none → define in the plan and get approval.
4. Justify each regression against a requirement; fix the rest, then rerun affected gates and this one.

| Area | Measure (only Impact Map areas) |
|------|---------|
| BFF | Median, P95, P99; throughput; CPU; memory; downstream call count |
| Webapp | React render counts, unnecessary renders, render duration, long tasks, responsiveness |
| Network | Request count, duplicates, loops, duration, payload size |

Tooling (unverified proposal): Chrome DevTools MCP for traces and network (not React-aware); React Profiler or `why-did-you-render` for renders (dev/profiling build); a render-count test to lock a scenario; k6 for BFF load (pending).

Output: before/after table per scenario with budget and verdict (pass / justified / fail), tied to the revision.
