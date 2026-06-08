# Verification Plan

## DUT

`counter.v`

## Intent

The design is a counter with:
- asynchronous active-high reset
- increment-by-one behavior on each rising edge of `i_clk`

## Checks

1. Lint
   - compile-time syntax and structural issues
   - common RTL problems across multiple linters

2. Dynamic simulation
   - reset clears the counter
   - count starts from zero after reset release
   - counter increments by one every cycle when reset is low
   - randomized reset pulses do not break expected behavior

3. Formal
   - reset implies zero output
   - a cycle immediately after reset holds zero
   - when reset stays low, the counter increments by one

## Closure Direction

For a larger block, the next step would be:
- add assertions at interface boundaries
- add a scoreboard/reference model
- add constrained-random stimulus
- add functional coverage
- add protocol and CDC-specific checks where needed
