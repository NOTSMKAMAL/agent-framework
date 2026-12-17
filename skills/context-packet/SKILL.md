---
name: context-packet
description: Assemble the minimum grounded context — owning module, interfaces, existing tests, schema, call sites — before editing. Use when starting work in an unfamiliar area, or when a change could plausibly belong in more than one place.
---

# Context Packet Assembly (S-2)

Retrieval quality matters more than prompt polish. Good context packages are small,
relevant, and explicit about why each artifact is present. Dumping the repo is not
context engineering; neither is editing from one function signature.

## When to use
Before any non-trivial edit, and always in an unfamiliar repository.

## What goes in the packet
1. **The owning module** and its public interface.
2. **Existing tests** covering the area — they encode the real contract.
3. **The data contract** — schema, migration, or repository API, if data is touched.
4. **Architecture note** — README section or ADR governing where this belongs.
5. **One or two call sites** — how it is actually used, not how it was meant to be.
6. **Conventions** — nearby error handling, logging, and naming patterns to match (R-4).

## Procedure
- Search by domain nouns first (`rg "waitlist|cancel"`), then by file layout.
- Read the tests before the implementation; they tell you what may not break.
- Trace one full flow from entry point to storage before deciding placement.
- Note conventions explicitly so R-4 can be applied rather than guessed at.

## Stopping condition
You can (a) name the module that should own the change, (b) predict which tests will
break, and (c) describe the change in one sentence per file. Until then, keep reading;
after that, stop reading and start planning — retrieval past this point is waste.

## Anti-patterns
- Editing based on a filename match without opening the file.
- Reading 30 files and building context you never use.
- Assuming a helper exists (R-12) — grep for it.
