# Tasks

## 1. Setup

- [ ] 1.1 Add the promotions service client to the BFF (base URL from configuration, 2 s timeout) and its WireMock mappings for `GET /promotions/codes/{code}`; verify: functional suite starts with the new mappings loaded

## 2. Valid code reduces the items subtotal (Traces: AC-01, AC-02 · Scenario: Percentage code applied, Rounding to the cent)

- [ ] 2.1 RED: add parameterized `discount.spec.js › applies percentage with half-up rounding` (BFF unit) from the decision matrix; verify: fails because no discount is computed
- [ ] 2.2 GREEN: compute the discount in the cart totals service, smallest change; verify: same test passes
- [ ] 2.3 REFACTOR: extract `applyDiscount` from the totals computation; verify: suite green
- [ ] 2.4 FUNC RED: add `cart-code.func.spec.js › 200 with the discounted total` with WireMock promotions stub (valid 10% code); verify: fails because `POST /cart/code` does not exist (404)
- [ ] 2.5 GREEN: add `POST /cart/code` calling the promotions client and returning the totals; verify: same test passes, promotions called once, no unmatched WireMock requests

## 3. Invalid or expired code is refused (Traces: AC-03 · Scenario: Expired code, Unknown code)

- [ ] 3.1 RED: add `discount.spec.js › refuses expired, not started and unknown codes`; verify: fails because every code is accepted
- [ ] 3.2 GREEN: check existence and validity dates; return the reason; verify: same test passes
- [ ] 3.3 FUNC RED: add `cart-code.func.spec.js › 422 for expired and unknown codes` with WireMock promotions stubs (expired code, 404); verify: fails because the BFF returns 200
- [ ] 3.4 GREEN: map validity results to 422 in `POST /cart/code`; verify: same test passes, promotions called once per request, no unmatched WireMock requests
- [ ] 3.5 FUNC RED: add `cart-code.func.spec.js › 503 when promotions fails or times out` (WireMock 500, and `fixedDelayMilliseconds` 3000) and `› 400 for an empty code without calling promotions`; verify: fails because the BFF returns 500 and calls promotions for an empty code
- [ ] 3.6 GREEN: handle promotions errors and timeouts as 503, validate input before the call; verify: same tests pass, journal count 0 for the invalid-input case

## 4. One code per order (Traces: AC-04 · Scenario: Second code replaces the first)

- [ ] 4.1 RED: add `cart.spec.js › second code replaces the first`; verify: fails because both discounts apply
- [ ] 4.2 GREEN: keep a single code on the cart; verify: same test passes

## 5. The charged total is the total shown (Traces: AC-05 · Scenario: Code expires between display and payment)

- [ ] 5.1 RED: add `orders.spec.js › refuses an order whose code expired after display` (unit, order service with the promotions client stubbed); verify: fails because the order is placed with the discount
- [ ] 5.2 GREEN: recompute the total and recheck expiry in `POST /orders`; verify: same test passes
- [ ] 5.3 FUNC RED: add `orders.func.spec.js › 409 when the code expired, payment never called` with WireMock promotions (expired) and payment stubs; verify: fails because the order is placed and payment is called
- [ ] 5.4 GREEN: return 409 with the new total before calling payment; verify: same test passes, payment journal count 0, no unmatched WireMock requests

## 6. Checkout page (Traces: AC-01 to AC-04)

- [ ] 6.1 RED: add `CheckoutCode.test.tsx › shows discount line and refusal messages`; verify: fails because the field does not exist
- [ ] 6.2 GREEN: add the code field and the discount line, using the server's result only; verify: same test passes

## 7. Integration checks

- [ ] 7.1 E2E: checkout journey with a valid code; verify: the project's E2E run passes, screenshots saved
- [ ] 7.2 Sonar new-code gate; verify: 100% of new lines and conditions, or exceptions recorded
