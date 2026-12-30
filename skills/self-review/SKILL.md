---
name: self-review
description: Critique your own diff against structural oracles and a review checklist before declaring a task done. Use at the end of every change, and when reviewing existing or AI-generated code.
---

# Self-Review Against Structural Oracles (S-7)

Functional tests ask *does the visible behavior match the requirement?* Structural oracles
ask *was this solved in the right place?* Both are needed — a patch can be functionally
correct and structurally wrong.

Self-review improves drafts. It is not independent proof. On security-sensitive paths,
human review before merge is mandatory.

## Run against the diff, line by line

**Scope** — Is every line traceable to an acceptance criterion? Anything out of the
declared scope (R-7)? Any drive-by edits (R-9)?

**Placement** — Is behavior in the module that owns it, or in the first convenient caller?

**Duplication** — Does this logic already exist? Will a future policy change require
editing several places?

**Coupling** — New dependency between modules that did not previously know about each
other? Justified?

**API discipline** — Did a small behavior change widen a public interface, add a boolean
flag to a signature, or bypass an existing interface with ad-hoc branching (R-19)?

**Extensibility** — When the analogous next requirement arrives, does core logic change
again? If yes, it was solved with a branch instead of an abstraction.

**Testability** — Can this be tested without heavy mocking? Heavy mocks signal tight coupling.

**Invariants** — Which invariants does this change preserve, and which test demonstrates it?

**Error paths** — What happens on failure, empty input, and concurrent access?

**Security** — Secrets, randomness, injection, input validation, privilege (`.agents/framework/core/SECURITY.md` and CS180 §6).

**Evidence** — Which claims are backed by a command actually run, and which are assumptions?
Say which (R-11).

## Output
Risky: answer each one in the report. Normal: check each one, and report only problems found and
anything unsure. Small: scope and evidence only. "Looks good" is not a review. List anything you
chose not to fix as a named follow-up.
