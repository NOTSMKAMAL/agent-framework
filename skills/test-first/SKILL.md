---
name: test-first
description: Define success as executable tests before implementing, and cover the critical scenarios rather than the happy path. Use for every behavior change, bug fix, and refactor of untested code.
---

# Test-First Verification (S-4)

Cheap generation makes verification the economically dominant activity. The harness — not
the prompt — decides whether the system is reliable.

## Procedure
1. Turn each acceptance criterion from the brief into a test name, before implementing.
2. For a bug: write the failing reproduction test first. Watch it fail for the right reason.
3. For a refactor of untested code: write **characterization tests** that pass against the
   current, badly designed code — they are the safety net. Then refactor. Then features.
4. Implement the minimum that makes the tests pass without violating §6 and §8 of `.agents/framework/reference/CS180.md`.
5. Run: targeted tests → module suite → full suite → linter/types. Report real output.

## Scenario checklist (weak harness vs strong)
A single happy-path test is coverage of roughly 1 of 6 critical scenarios. Cover:
- normal case
- each boundary / edge value
- invalid input
- empty or null input
- duplicate or repeated action (idempotency)
- each explicit "must not happen" rule from the brief
- the cross-module interaction, not just the unit
- the invariant that must hold after every operation (counts, ordering, totals)

## Input selection
The input space is effectively infinite; aim for the fewest inputs that find the most
problems with little overlap.
- **Black box** — from the spec: valid, boundary, invalid, empty, duplicate.
- **White box** — from the code: every statement executed, every branch taken both ways.
  Branch coverage is the practical target.

## Test quality
One behavior per test; the name states the behavior; arrange–act–assert; no branching or
loops in test logic; deterministic (inject clock, randomness, network); assert on
observable behavior, not internals — implementation-coupled tests block refactoring.

## Honesty
Testing shows the presence of defects, not their absence. Always state what is not covered.
