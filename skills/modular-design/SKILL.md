---
name: modular-design
description: Place behavior in the module that owns it and keep boundaries clean — cohesion, coupling, SOLID, information hiding. Use when adding or moving behavior, adding a variant of an existing thing, or deciding where new code belongs.
---

# Modular Design (S-3)

The most common structural failure in generated code: the patch is functionally correct
but placed in the wrong module, with logic pasted into the first matching caller. It
passes today and raises the cost of every future change.

## Placement decision
1. Which module's **responsibility** is this? ("If this rule changed, whose job is it?")
2. Does that module already expose a seam for it? Use it.
3. If the natural owner does not exist yet, say so — do not park the logic somewhere
   convenient (R-2).

Healthy fix: behavior in the owning module, existing APIs and test seams reused, nearby
tests extended. Shortcut fix: special case pasted into the first matching caller,
intended API bypassed with ad-hoc branching, surface test that proves behavior but not design.

## SOLID, applied
- **SRP** — one reason to change per module. If the description needs "and", split it.
- **OCP** — a new variant should arrive as a new implementation, not a new branch in
  central logic. `if (format == "csv") … else if (format == "markdown")` means the design
  should have been a registry of exporters (R-17).
- **LSP** — a subtype must satisfy every provable property of its base. If a subclass has
  to strengthen a precondition or break a base-class invariant, it is not a subtype
  (the square/rectangle trap).
- **ISP** — lean interfaces. A client must not be forced to implement methods it does not
  use; split fat interfaces by client need.
- **DIP** — high-level policy depends on an abstraction; concrete implementations depend on
  the same abstraction. Inject, don't construct (R-18).

## Cohesion and coupling
High cohesion: the parts of a module are closely related and serve one task.
Low coupling: few, narrow, explicit interactions across boundaries. Information hiding is
the mechanism — expose the contract, hide the representation.

## Change locality test
Ask: *when the analogous next requirement arrives, how many files change?* If the answer
is more than one, the abstraction is in the wrong place. Good design localizes change.

## Restraint
Do not add an interface, layer, or generic parameter without at least two real consumers or
a named likely change. "Design is unnecessarily general" is on the code-smell list too.
