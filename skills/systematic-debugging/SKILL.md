---
name: systematic-debugging
description: Find the root cause of a failure by reproduce, minimize, localize, hypothesize, fix, regress. Use for any bug report, crash, failing test, or unexpected behavior — instead of guess-and-check edits.
---

# Systematic Debugging (S-5)

Debugging is fault localization, run as hypothesis → action → observation. Not
guess-and-check.

## Procedure

**1. Reproduce.** Deterministically, before touching anything. Record exact input,
environment, expected vs actual. No reproduction → no verified fix (R-11).

**2. Minimize (delta debugging).** Shrink the failing case:
- Split the input in half. Test each half.
- If one half still fails, recurse on it.
- If both halves pass, the cause spans them: increase granularity (n → 2n), test the
  subsets, then test the **complements** (input minus each subset).
- Reduce and repeat until 1-minimal — removing any remaining element makes it pass.
A minimal failing case usually names the cause on its own.

**3. Localize.** Use evidence, not reading:
- stack trace and the last frame you own
- `git bisect` when it used to work
- logging at module boundaries to find which side of the seam the value goes wrong
- differential comparison: the same trace on a passing input

**4. Hypothesize.** Write it falsifiably: "X fails because Y is Z when W."

**5. Test one hypothesis at a time.** One change, one observation. Multiple simultaneous
changes destroy the signal. Record each eliminated hypothesis — that is progress.

**6. Fix the root cause.** Ask: why did this value get here, and what else can reach the
same state? A null check at the crash site is a symptom patch unless null is genuinely
valid there — and then it needs a comment saying why.

**7. Regression test.** The reproduction becomes a permanent test (R-21).

**8. Search for siblings.** The same mistake usually exists elsewhere. Grep the pattern.

## Banned
- Random edits to see what happens.
- `try/catch` that makes the error disappear.
- Editing a test to match broken behavior (R-25).
- "Fixed" without knowing why it broke.

## Stop condition
Three failed attempts on the same approach → stop, re-diagnose from evidence, report what
was tried and learned (R-29).
