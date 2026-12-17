---
name: spec-first
description: Turn a code request into a written Task / Scope / Constraints / Acceptance Criteria brief before any edit. Use at the start of any feature, refactor, or multi-file change, and whenever a request is ambiguous.
---

# Spec-First Task Brief (S-1)

Most agent failures are unasked requirements, not model errors. A prompt is a
lightweight requirements artifact — write it down before editing.

## When to use
- Any new feature, behavior change, or change touching more than one file.
- Any request where two readings would produce materially different systems.
- Skip for typos, comment fixes, and single-constant changes (R-30).

## Procedure

1. **Restate the task** in one or two sentences of intended behavior. If the restatement
   is harder to write than the request, the request is ambiguous — ask.
2. **Declare scope**: files/modules that may be edited, and files that must not be.
   Naming the out-of-scope set is what keeps the diff bounded.
3. **List constraints**: invariants that must hold, existing conventions to match,
   compatibility and performance limits, data that must not be lost.
4. **Write acceptance criteria** as checkable statements, each mappable to a test.
   Include the negative rules — what must *not* happen.
5. **Write "out of scope"** explicitly, so deferred work is visible rather than forgotten.
6. **Ask now** if a criterion cannot be stated without guessing. One round of questions
   before coding beats a rewrite after.

## Weak vs strong

Weak: "Add RSVP cancellation and waitlist promotion. Make it work."

Strong:
- **Task**: Cancel a confirmed RSVP; if a seat opens, promote the earliest waitlisted user.
- **Scope**: `rsvp_service`, `notification_service`, their tests. Do not edit `user_service`.
- **Constraints**: FIFO waitlist order preserved; no promotion if the event is closed;
  a promoted user receives exactly one notification.
- **Acceptance**: cancel a confirmed RSVP frees a seat; earliest waitlisted user is
  promoted; duplicate cancel is a no-op; closed event → no promotion; seat count invariant
  holds after every operation.
- **Out of scope**: refunds, calendar sync.

The second version is an engineering artifact. It also produces the test list for free.

## Output
Write the brief into the response (and into the PR body for multi-step work) before the
first edit. Use `.agents/framework/templates/TASK_BRIEF.md`.
