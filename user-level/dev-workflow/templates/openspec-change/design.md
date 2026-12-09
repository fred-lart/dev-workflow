# Design: Discount codes at checkout

## Context

The React webapp calls the Node.js BFF. Totals are computed in the BFF's cart totals module and recomputed by the BFF's `POST /orders`. Codes are managed by marketing in the downstream **promotions service** (`GET /promotions/codes/{code}` returns percentage and validity dates), which nothing calls at checkout today. In functional tests, the promotions and payment services are WireMock stubs.

## Goals / Non-Goals

**Goals:** redeem one percentage code at checkout; the charged total equals the displayed total.

**Non-Goals:** fixed-amount codes, stacking, shipping discounts, code administration.

## Approaches

| Approach | Trade-offs | Picked |
|----------|------------|--------|
| A. Validate and compute on the server, page displays the result | One request when a code is entered; no total logic in the browser; matches how totals work today | **Yes**, by the developer: "the browser must never compute a price" |
| B. Validate on the server, compute the discount in the page | Instant feedback; duplicates the rounding rule in two places, risk of a displayed total differing from the charged one | No |
| C. Apply the code only at payment | Simplest; the customer does not see the reduced total before paying, which fails AC-02 | No |

## Decisions

- **Rounding**: nearest cent, half up, applied to the discount amount, not to each item (D-02, developer). Reason: matches how support computes it by hand today.
- **Expiry is checked again at order time** (D-05, developer): a code valid when displayed but expired at payment blocks the order and shows the new total (AC-05).
- **Error messages** come from the existing checkout message catalogue; wording reviewed by the product owner *(agent's call: reuse the catalogue rather than new copy; product owner to confirm the two sentences)*.

## Risks / Trade-offs

- A code shared publicly could be used widely: out of scope here; marketing controls validity dates. Rate limiting of code attempts uses the existing checkout rate limiter.

## Testing strategy

Level matrix (see the workflow's test pyramid):

| Scenario | Unit | BFF functional (WireMock stubs) | Webapp integration | E2E |
|----------|------|---------------------------------|--------------------|-----|
| Percentage code applied | Discount computation, parameterized from the decision matrix | `POST /cart/code` 200 with the discounted total; promotions `GET /promotions/codes/SPRING10` → 200 | Discount line shown | Checkout journey |
| Rounding to the cent | Rounding cases in the same parameterized test | — (logic proven at unit level) | — | — |
| Expired code | Validity rules | `POST /cart/code` 422 "expired"; promotions stub returns an expired code | Refusal message shown | — |
| Unknown code | Validity rules | `POST /cart/code` 422 "not valid"; promotions → 404 | Refusal message shown | — |
| Second code replaces the first | Cart keeps a single code | — | — | — |
| Code expires between display and payment | — | `POST /orders` 409 with the new total; promotions stub returns expired; payment service never called (journal count 0) | Confirmation asked again | — |

BFF functional minimum per endpoint touched:

| Endpoint | Downstream calls verified | Downstream failures | Input validation |
|----------|---------------------------|---------------------|------------------|
| `POST /cart/code` | promotions `GET /promotions/codes/{code}` called once | promotions → 500 gives 503 "try again"; promotions delay beyond 2 s timeout gives 503 | empty or over-long code → 400, promotions not called |
| `POST /orders` | promotions rechecked; payment called with the discounted total | promotions → 500 blocks the order with 503, payment not called | (unchanged) |

## Required proofs

- Screenshots of the checkout before and after a valid code, and with an expired code.
- BFF functional suite results, with no unmatched WireMock requests.
- E2E run of the checkout journey.
- Sonar new-code result for the merge request revision.

## File changes

- BFF: promotions client, cart totals module (discount computation), new `POST /cart/code`, `POST /orders` (recompute, recheck expiry).
- BFF functional tests and WireMock mappings for the promotions service.
- Webapp checkout page: code field, messages, display of the discount line.
