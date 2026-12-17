---
name: refactoring
description: Improve internal structure without changing external behavior, never mixed with feature work. Use when code smells block a change, before adding a feature to messy code, or when asked to clean up.
---

# Refactoring — Two Hats (S-6)

Refactoring: improving internal structure **without altering external behavior**. It is not
optimizing, not adding features, not debugging.

## The two hats
You wear exactly one at a time:
- **Refactoring hat** — restructure only. No new behavior. No new tests (unless an API
  moved).
- **Feature hat** — add behavior only. Do not restructure.

Never both in one commit (R-8). Structure commit first, then behavior — a reviewer can then
read the behavior diff on its own.

## The safe sequence
1. Write tests that verify current external behavior. They must pass against the current,
   badly designed code (characterization tests).
2. Refactor in small steps, running tests after each. Some tests may break — those are bugs
   found; fix them.
3. Only then add the new feature, under the feature hat.

Without step 1, a refactor is a rewrite with extra confidence.

## Smells worth acting on
- Duplicated code / clones — one policy change requires editing several places.
- Poor abstraction — change one place, must change others.
- Oversized function, class, parameter list; deep nesting.
- Low cohesion within a module; high coupling between modules.
- Poor encapsulation; a "middle man" that only forwards; a data class with no behavior.
- Dead code. Design unnecessarily general, or too specific to extend.

**"Don't touch that module, it's fragile"** is a design smell, not a fact of life. Good
design lowers the cost and risk of change.

## Restraint
Refactor what the current task actually requires. Wholesale cleanup of untouched code is a
scope violation (R-9). Note further smells as follow-ups instead.

## Technical debt
Debt is code that makes future change harder: copy-paste fixes, rushed interfaces, unclear
ownership, skipped tests, weak boundaries. When taking on debt deliberately under time
pressure, name it and say where it will hurt (R-27).
