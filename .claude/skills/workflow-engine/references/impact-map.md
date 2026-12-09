# Impact Map

*Active for `standard` and `full`, or when scope ≥ 2 (see [controls](controls.md)). Built during research, before planning. Used to choose E2E journeys, proofs, performance scenarios and reviewers' focus.*

## Method

Work from the acceptance criteria outward, using `Grep`, `Glob` and reading (delegate questions to the `fact-finder` agent when the search is wide). For each criterion:

1. **Entry points**: the pages, routes, API endpoints, jobs, events or CLI commands where the behavior starts.
2. **Change points**: the components, functions or modules that will have to change. These are the starting points of the plan.
3. **Callers, one level and then outward**: who uses each change point (imports, call sites, route registrations, event subscribers). Follow until the code no longer depends on the changed behavior.
4. **Shared state and contracts**: data models, database tables, caches, API schemas, feature flags, configuration and translations read or written by the change points.
5. **Outside the repository**: services, other repositories or teams that call or are called by the changed code, as far as the code shows it.

## Confirmed or potential

- **Confirmed**: traced through code, with a `path:line` source.
- **Potential**: suggested by a name, dynamic dispatch, reflection, string-based routing, configuration or a shared table, but not traced end to end. Say what would confirm it.

A potential impact on a critical area (payment, authentication, personal data) is treated as confirmed for risk scoring until disproved.

## Output

Saved in the local workspace as `~/.dev-workflow/<project>/<ticket-id>/impact-map.md`, created from `~/.claude/dev-workflow/templates/ticket/impact-map.md`:

| Area | Item | Why it is affected | Source | Status | Covered by |
|------|------|--------------------|--------|--------|------------|
| Page | Cart | Shows the discounted total | `src/pages/cart.tsx:31` | confirmed | AC-02 |
| API | `POST /orders` | Reads the total | `src/api/orders.ts:88` | potential: computed again server side? | — |

*Covered by* is the criterion, test or proof that will exercise the item; an empty cell is a gap to resolve in planning (a test, a proof, or a recorded decision that it is out of scope).

In the OpenSpec change, `proposal.md` `## Impact` gives the summary (areas and confirmed items, potential ones flagged). The full map stays local; the merge request description shows the relevant part (see [mr-composer](mr-composer.md)).

## Re-assess

An unexpected dependency found here raises the scope score (see [risk-scoring](risk-scoring.md)) and may add controls.
