---
name: ship
description: Walk the Definition of Done with evidence and prepare the commit message and PR description. Use when a change looks finished, before committing or asking the owner to merge.
---

# Ship

Answer every Definition of Done item (the core block in AGENTS.md; `reference/CS180.md` §13 for Risky tasks)
with evidence, not assertion. Anything unchecked is reported as unfinished. Never round up to done.

## Steps
1. Run the `verify` skill, unless its results still count for the final diff (U-3).
2. Run the `self-review` skill against the final diff.
3. Scan the diff for secrets, debug prints, commented-out code, scratch files and files you didn't
   mean to change (SEC-3, R-40). Confirm no file you didn't make is included (M-8).
4. If the diff mixes refactoring with behavior changes, propose how to split it (R-8, R-34) instead
   of shipping it as one.
5. If any changed path is in Project → Sensitive paths, say that a security review by another agent
   is required before merge (SEC-14, M-16).

## Produce (never commit or push yourself; the owner runs the commands, M-5)
- Commit message(s): imperative subject under about 70 characters; body says why.
- PR description: what, why, how verified, what is not covered (R-39).
- The report for the task's level (`templates/REPORT.md`), ending with the owner's git commands (M-5).
