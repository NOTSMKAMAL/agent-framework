---
name: verify
description: Run the full verification gate (targeted tests, module and full suite, lint, types, manual checks) and report real output. Use before believing a change works, before any report, and whenever someone asks "does it work?".
---

# Verify

No claim without a command behind it (R-11). This skill reports; it does not fix anything unless asked.

## Reuse or run (U-3)
If these checks already ran on this exact state, cite that result instead of running them again. The state
is the same only if no code, test, configuration, dependency or environment changed since. A docs-only edit
cancels only docs checks. If unsure, run them. Never reuse another agent's results in a review.

## Procedure
Run the checks that apply: a Small docs change doesn't need the app's test suite; say so. Use the commands in the project's AGENTS.md → Commands. Run, in order, and record actual output:

1. Targeted tests for the changed behavior.
2. The affected module's tests.
3. The full suite. If it is too slow, say which subset you ran and why (R-23).
4. Linter.
5. Type checker.
6. Build or bundle check, if the project has one (for example the app bundles without errors).
7. Anything automation can't cover (UI, device, external service): list it as a manual check with
   screen or step, action, expected result (R-41).

## Report
- Before and after pass counts. For passing runs, counts are enough; use the quiet flags (U-2).
- Every failure and warning in full; never summarize a failure away.
- Anything suppressed or skipped. This should be nothing (R-15); if something is, say who decided it.
- What remains unverified, and why.
