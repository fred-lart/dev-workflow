## Purpose

Lets a customer redeem a marketing discount code at checkout, and defines how the code changes the order total.

## ADDED Requirements

### Requirement: Valid code reduces the items subtotal
The system SHALL reduce the items subtotal by the code's percentage when the customer enters a valid discount code at checkout, rounded to the nearest cent, half up. Shipping and tax SHALL NOT be discounted.
Traces: AC-01, AC-02

#### Scenario: Percentage code applied
- **GIVEN** a cart with an items subtotal of 80.00 and shipping of 5.00
- **WHEN** the customer enters a valid 10% code
- **THEN** the discount shown is 8.00
- **AND** the order total is 77.00 plus tax

#### Scenario: Rounding to the cent
- **GIVEN** an items subtotal of 19.99
- **WHEN** the customer enters a valid 15% code
- **THEN** the discount is 3.00

### Requirement: Invalid or expired code is refused
The system MUST refuse a code that does not exist, has not started or has expired, leave the total unchanged, and tell the customer why in one sentence.
Traces: AC-03

#### Scenario: Expired code
- **GIVEN** a code whose validity ended yesterday
- **WHEN** the customer enters it
- **THEN** the total is unchanged
- **AND** the message says the code has expired

#### Scenario: Unknown code
- **WHEN** the customer enters a code that does not exist
- **THEN** the total is unchanged
- **AND** the message says the code is not valid

### Requirement: One code per order
The system SHALL accept at most one discount code per order; entering a second code SHALL replace the first.
Traces: AC-04

#### Scenario: Second code replaces the first
- **GIVEN** a 10% code is applied
- **WHEN** the customer enters a valid 20% code
- **THEN** only the 20% discount applies

### Requirement: The charged total is the total shown
The system MUST charge the order total computed on the server at order time, and it SHALL equal the total shown to the customer when the code is still valid.
Traces: AC-05

#### Scenario: Code expires between display and payment
- **GIVEN** a code applied at 23:59 that expires at midnight
- **WHEN** the customer places the order at 00:01
- **THEN** the order is not placed
- **AND** the customer sees the total without discount and is asked to confirm again
