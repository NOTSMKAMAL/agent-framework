# Project: <name>

> The part of AGENTS.md the framework can't know. Every fact cites its source file. Keep it true
> (M-12). Anything unconfirmed goes under Open questions, never guessed (R-12).
> Keep it under about 100 lines: every agent reads it on every task. Move long notes, history and fixed
> issues to `docs/` and link them with one line on when to open them. Delete rows that don't apply.

## What it is
One paragraph: what the system does, for whom, and its current goal (for example "v1: ship to the
App Store").

## Team and lanes (M-6, M-16)
| Who | Role | Lane | Branch prefix |
|---|---|---|---|
| <owner> | Owner | Decisions, approvals, device testing, all merges, deploys | <handle>/ |
| <agent> | Main coder | All code | <agent>/ |
| <agent> | Planner and reviewer | Briefs, reviews, fix prompts | <agent>/ |
| <agent> | Security reviewer / escalation | Reviews sensitive paths; takes over after 3 failed attempts | <agent>/ |

Git: read-only for agents; the owner runs every write (M-5).

## Commands (M-14)
- Install (from lockfile):
- Run:
- Test:
- Test one file:
- Lint:
- Type check:
- Build / bundle check:
- **Verify (all of the above that must pass before "done"):**

## Environment (M-13)
- Runtime and version (and the file that pins it):
- Package manager:
- Required env var **names** (values never go here): see `.env.example`

## Architecture
Pattern (layered, client-server, other):

| Module / path | Owns | Must not |
|---|---|---|
|  |  |  |

Key data flow (one important request, end to end):

## Invariants
Things that must always hold:
-

## Sensitive paths (SEC-14, Gate 1)
Any change here is Risky: owner approval before editing, security review before merge:
-

## Off limits
Never edited without explicit approval:
-

## Design (M-17)
Design spec: <path, status (draft or LOCKED), or "none">
Brief: `docs/design/DESIGN_BRIEF.md`. Design app: <OpenPencil, or other>
Design folder: `docs/design/` with `source/` (the finished design files), `reference/` (approved pictures),
`reviews/` (built screens and comparison pages)

## MCP servers allowed (MCP-1)
| Server | Scope | Mode | Why |
|---|---|---|---|
|  |  | read-only |  |

## Known issues and debt
| Issue | Status | Where it hurts | Don't make it worse by |
|---|---|---|---|
|  |  |  |  |

## Rule overrides (M-15)
| Rule | Override | Reason | Approved by, date |
|---|---|---|---|
|  |  |  |  |

## Open questions
-
