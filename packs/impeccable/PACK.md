# Pack: impeccable

A detector for generic AI-looking design, plus a design skill: https://github.com/pbakaus/impeccable
(Apache-2.0). Reviewed 2026-12-29 at version 4.13.22, from its source and a hands-on run.

**This pack uses only the detector.** It needs no install, makes no network calls while offline mode is
set, uses no AI, and returns the same answer every time. The full skill is not installed; see below.

## Command
Set both variables first. They stop update checks, catalog downloads and usage data.
```bash
export IMPECCABLE_OFFLINE=1 DO_NOT_TRACK=1                        # macOS, Linux, Git Bash
npx --yes impeccable@4.13.22 detect http://localhost:3000
```
```powershell
$env:IMPECCABLE_OFFLINE=1; $env:DO_NOT_TRACK=1                    # PowerShell
npx --yes impeccable@4.13.22 detect http://localhost:3000
```
Exit 0: nothing found. Exit 2: findings, each with a line number and a fix. Add `--json` for scripts,
`--viewport 390x844` for a phone width when scanning a URL, `--list-rules` for the catalog.

## What it can read, and what it can't
| Input | Result |
|---|---|
| HTML files and web pages (URLs need Chrome installed) | Full check, including computed contrast |
| React with Tailwind or CSS | Pattern rules only |
| **React Native (`StyleSheet`)** | **Nothing. It exits 0 and looks clean.** Tested with a side stripe and 2:1 text: no findings |

Use it on built web pages during `design-review`. Never run it on a native app's code or report a native
screen as "passed" from it (R-11). A design can be checked too, before it's built: export its frame from OpenPencil with
`-f html --html standalone`, run the detector on that file, and ignore spacing findings, which come from the export. The app's code gets `check-design-tokens.sh`
and `design-review`.

## Reading the findings
- The owner's design, the brief and a LOCKED spec win. If the spec chose Inter or a cream background with a reason, the
  finding is expected: say so and move on. Don't edit the design to silence a tool.
- Fix every contrast finding (D-9 has no exceptions).
- "Nothing found" means no known clichés. It doesn't mean the design is good; that's D-6's job.

## Why the full skill isn't installed
Its `init`, `document` and new-design commands write and replace their own PRODUCT.md and DESIGN.md,
choose visual directions from an online catalog, and add hooks to every edit. That competes with the
brief, the spec and the owner's pick (D-1, D-2, D-19), and `design-review` already covers critique.
If the owner wants one of its commands for a task, install it for that project only, without hooks:
`npx impeccable@4.13.22 install --project --no-hooks --providers=claude,codex`, then use only commands
that critique or refine (`critique`, `audit`, `polish`, `quieter`, `distill`), never the ones above.
