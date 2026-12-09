# Design: Discount codes at checkout

## Context

Totals are computed in the cart totals service and recomputed by `POST /orders`. The checkout page currently displays the cart totals service's result. Codes already exist in the back office database (table of codes with percentage and validity dates) but nothing reads them at checkout.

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

- **Unit**: discount computation and rounding, as one parameterized test from the decision matrix (percentages × subtotals × rounding edges); validity rules (not started, expired, valid).
- **Integration**: `POST /orders` recomputes and refuses an expired code; the totals service reads codes.
- **E2E**: one journey: enter a code at checkout, see the reduced total, pay, see it in the confirmation.

## Required proofs

- Screenshots of the checkout before and after a valid code, and with an expired code.
- E2E run of the checkout journey.
- Sonar new-code result for the merge request revision.

## File changes

- Cart totals service: discount computation and code lookup.
- `POST /orders`: recompute with the code, check expiry.
- Checkout page: code field, messages, display of the discount line.
