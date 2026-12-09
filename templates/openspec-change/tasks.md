# Tasks

## 1. Setup

- [ ] 1.1 Add a read-only repository function for codes by value; verify: integration test reads a seeded code

## 2. Valid code reduces the items subtotal (Traces: AC-01, AC-02 · Scenario: Percentage code applied, Rounding to the cent)

- [ ] 2.1 RED: add parameterized `discount.test.ts › applies percentage with half-up rounding` from the decision matrix; verify: fails because no discount is computed
- [ ] 2.2 GREEN: compute the discount in the cart totals service, smallest change; verify: same test passes
- [ ] 2.3 REFACTOR: extract `applyDiscount` from the totals computation; verify: suite green

## 3. Invalid or expired code is refused (Traces: AC-03 · Scenario: Expired code, Unknown code)

- [ ] 3.1 RED: add `discount.test.ts › refuses expired, not started and unknown codes`; verify: fails because every code is accepted
- [ ] 3.2 GREEN: check existence and validity dates; return the reason; verify: same test passes

## 4. One code per order (Traces: AC-04 · Scenario: Second code replaces the first)

- [ ] 4.1 RED: add `cart.test.ts › second code replaces the first`; verify: fails because both discounts apply
- [ ] 4.2 GREEN: keep a single code on the cart; verify: same test passes

## 5. The charged total is the total shown (Traces: AC-05 · Scenario: Code expires between display and payment)

- [ ] 5.1 RED: add `orders.integration.test.ts › refuses an order whose code expired after display`; verify: fails because the order is placed with the discount
- [ ] 5.2 GREEN: recompute the total and recheck expiry in `POST /orders`; verify: same test passes

## 6. Checkout page (Traces: AC-01 to AC-04)

- [ ] 6.1 RED: add `CheckoutCode.test.tsx › shows discount line and refusal messages`; verify: fails because the field does not exist
- [ ] 6.2 GREEN: add the code field and the discount line, using the server's result only; verify: same test passes

## 7. Integration checks

- [ ] 7.1 E2E: checkout journey with a valid code; verify: Playwright run passes, screenshots saved
- [ ] 7.2 Sonar new-code gate; verify: 100% of new lines and conditions, or exceptions recorded
