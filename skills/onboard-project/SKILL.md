---
name: onboard-project
description: Adopt this framework in an existing repository by reading the codebase and filling in the Project section of AGENTS.md, without changing code. Use right after installing the framework into a repo that already has code.
---

# Onboard an existing project

Goal: every agent that opens this repo knows what the system is, how to run and verify it, what it
must never break, and what is sensitive. Read-only except AGENTS.md (and `.gitignore` if a secret
file is unignored, which you report first).

## Procedure
1. Branch: `<agent>/onboard` from an up-to-date default branch (M-1, M-2).
2. Read, without editing: README, package or build manifests, lockfiles, config (app, build, CI),
   the source tree, tests, any existing agent files (`CLAUDE.md`, `CLAUDE.local.md`, `GEMINI.md`,
   `.cursor/rules`, `.github/copilot-instructions.md`, a previous `AGENTS.md`), and the last ~50 commits.
3. Fill the **Project** section of AGENTS.md using `.agents/framework/templates/PROJECT.md`:
   what it is, team and lanes (ask the owner if unknown), commands, environment versions,
   architecture table, data flow, invariants, sensitive paths, off-limits files, design spec location,
   allowed MCP servers, known issues and debt, rule overrides.
   Keep the Project section under about 100 lines: every agent reads it on every task. Longer architecture
   notes, history and finished issues go in `docs/`, with a link and one line on when to open them.
4. **Every fact needs evidence.** Cite the file it came from. Anything you can't confirm goes under
   Open questions; never guess (R-12).
5. Carry over project knowledge from older agent files into the Project section, then list those
   files in the report so the owner can decide whether to delete them. Don't delete them yourself.
6. Security sweep, read-only: run `git check-ignore -v` on every secret-looking file you find; look
   for secrets in history with the project's secret scanner if one is installed; list data-access
   rules, server functions and payment code as sensitive paths. Report findings; don't fix.
7. Run the verify commands you found and record whether they actually work today (M-14).

## Report
The full report, plus: a table of facts with their source files, open questions, older agent
files found, security findings, and which verify commands pass or fail right now.
