# Report: <task>

> Pick the form that matches the task's level (core block, "Size the task first"; M-11).
> Results are real output (R-11). A result reused from earlier says so (U-3).

# Short form (Small and Normal)

**Level:**   **Branch:**

- **Changed:** <files, what and why, one line each>
- **Verified:** <command → result, with before and after test counts>
- **Not verified:** <screen or step, action, expected result; or "nothing outstanding">
- **Security:** <SEC rules touched and how they're met; or "no sensitive paths touched">
- **UI** (only if UI changed): <screenshots, comparison page, polish made, Taste log entries>
- **Notes** (only if any): <debt created, others' changes seen, other-lane issues, design changes to propose>
- **Commands for the owner:** the exact `git add`, `git commit` and `git push` lines (M-5)

Never leave out Not verified or Security. Skip the lines marked "only if" when they're empty.

---

# Full form (Risky)

**Agent:**  **Branch:**  **Base:** <default branch @ commit>

## 1. Files changed
| File | Change |
|---|---|
|  |  |

## 2. What changed and why (R-26)
Approach, and the alternative rejected:

## 3. Evidence (R-11, R-23, M-14)
| Check | Command | Result |
|---|---|---|
| Tests before |  |  |
| Tests after |  |  |
| Lint |  |  |
| Types |  |  |
| Build / bundle |  |  |

## 4. Not verified (R-41)
| Screen or step | Action | Expected result |
|---|---|---|
|  |  |  |

## 5. Debt and follow-ups (R-27)
-

## 6. Others' changes and other-lane issues (M-7, M-8)
-

## 7. Security
Rules touched, and how each is met (file:line), or "No sensitive paths touched."
Security review needed before merge (SEC-14)? yes / no

## 8. Design (UI changes only; D-5, D-13, D-14, D-22)
- Screenshots of every changed screen and state, and the comparison page for each approved screen (or
  "not captured" and why):
- Differences from the approved image, each labeled polish or design change:
- Polish made without a spec change (each item, file:line):
- Design changes needed (proposed spec edits, not made):
- Taste log entries added:

## 9. Commands for the owner (M-5: agents never commit or push)
```
git add -- <file> <file> ...
git commit -m "<message>"
git push -u origin <branch>
```
