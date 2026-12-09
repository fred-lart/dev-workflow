# Proposal: Discount codes at checkout

## Why

Marketing runs seasonal campaigns with printed codes, but customers cannot redeem them online: support applies them by hand after the order, about 300 times a month. Customers must be able to enter a code at checkout and see the reduced total before paying.

## What Changes

- **In scope**: entering one discount code on the checkout page; percentage codes; validity dates; the discounted total shown before payment and charged.
- **Out of scope**: fixed-amount codes, stacking several codes, codes on shipping costs (D-04), creating codes (done by marketing in the back office, unchanged).
- **Approach**: validate the code on the server when it is entered, and compute the total on the server only; the page displays what the server returns (chosen by the developer, see design).

## Capabilities

### New Capabilities
- `checkout-discounts`: redeeming a discount code at checkout and its effect on the order total.

### Modified Capabilities

## Impact

- **Confirmed**: webapp checkout page; BFF cart totals module, new `POST /cart/code`, `POST /orders` (recomputes the total); order confirmation email (shows the total).
- **Downstream**: the promotions service, existing, newly called by the BFF (`GET /promotions/codes/{code}`); the payment service, called as today with the discounted total.
- **Potential**: the monthly revenue export reads order totals; to confirm with the data team (open question 1).
- **Dependencies**: none added.

## Terms

- **Discount code**: a code created by marketing that reduces the price of the items in one order by a percentage.
- **Items subtotal**: the sum of item prices before discount, shipping and tax.
- **Order total**: items subtotal minus discount, plus shipping and tax.

## Risk and controls

- **Scores**: business impact 2, scope 2, uncertainty 1, reversibility 1 (total 6): preset `standard`.
- **Active controls**: plan approval, Impact Map, decision matrix, acceptance validation, Sonar, code review, security review (input from the customer), proofs.
- **Disabled**: performance gate, by the developer: the change adds one indexed lookup per checkout.

## Open questions

1. Does the monthly revenue export need the discount as a separate column? Owner: data team. Blocks nothing in scope.
