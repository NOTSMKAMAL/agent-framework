# Changelog

Versions follow semver: a MAJOR bump changes or removes a rule ID or a file projects rely on; MINOR
adds rules, skills or packs; PATCH fixes wording. Rule IDs are never reused.

## 2.0.0 (2026-12-29)
Design moves out of the terminal: questions in a chat, design in OpenPencil, code in the terminal. Set by the
owner after the first real project, where terminal-made designs failed.
**Breaking** (rule meaning changed, approved by the owner):
- D-19: was "three directions before one build", drawn by an agent. Now the owner designs in the design app
  with an agent, and terminal agents don't draw candidates.
- Skill `design-explore` is retired. The installer removes it from projects on update.

Added:
- `templates/CHAT_START.md`: questions any chat AI asks before a project, ending in a project brief, a design
  brief and the first design prompt.
- `templates/CANVAS_RULES.md`: standing rules for the design app, pasted once into its settings.
- Skill `design-to-build`: freezes the finished design, reads exact values from the file, settles what a picture
  can't show, stops once for approval, then builds and compares.
- DESIGN_SPEC gains "Not in the picture"; DESIGN_BRIEF gains Content and Taste log.

Changed:
- D-1 needs 2–3 references in words; images are attached in the design app. D-7's two-round limit is for built
  screens only. The owner's own references and edits override the D-10 list. Reference images stay out of the repo.
- `design-brief` covers only the brief; the spec moved to `design-to-build`.
- Pack `openpencil` rewritten around the app, with its setup and "update needed" fix.

Fixed (found by running the later steps before a project reached them):
- `verify.yml` and `security.yml` failed on a repo with no code yet. They now pass and say nothing was checked.
- `verify.yml` skipped a missing or differently named script without a word. It now accepts `type-check`, reads
  `.nvmrc` and `engines`, runs `build`, and warns about each check that didn't run.
- `compare-screens.sh` couldn't compare a scrolling web page, and showed desktop designs at phone width. New `--page`.
- `install.ps1`: an unquoted `--packs a,b` arrived as "a b" and was rejected.
- `init-project` read none of the owner's earlier answers and didn't name the scripts CI runs.

## 1.0.0 (2026-12-29)
Less process for small work, shorter sessions, one definition of how much process a task needs.
**Breaking** (rule meanings changed, approved by the owner):
- Three task levels, defined only in CORE: Small, Normal, Risky. Risk beats size.
- M-9: the brief matches the level. Only Risky tasks wait for approval; before, every task did, which
  contradicted CORE and `spec-first`.
- M-10: Gate 1 is the approval step for Risky tasks. Its list now names everything SEC-14 always treats as
  sensitive (server functions, data rules, CI, app and build config, `.gitignore`), because Normal tasks no
  longer wait for approval.
- M-11: short report for Small and Normal, full report for Risky.

Added:
- `core/USAGE.md`, U-1 to U-4: one task per session, fetch narrowly, reuse results only while nothing changed,
  choose model and effort at the start.
- Usage defaults for Claude Code and Codex (`templates/agent-settings/`). The installer writes them only if
  the project has no such file, and prints what to add otherwise.
- `templates/HANDOFF.md`. Installer reports the size of AGENTS.md and warns near Codex's limit.
- `security-reviewer` runs on the strongest standard model in Claude Code, whatever the session uses.

Changed:
- CORE went from 141 to 105 lines. Design rules are now a pointer to `core/DESIGN.md`; the skills table is a
  short list, since agents already load skill descriptions. No SEC rule was removed or weakened.

Fixed:
- PROJECT template still asked whether agents may commit (M-5 settled that in 0.3.0).
- `init-project` pointed at a CI folder that isn't installed.

## 0.4.0 (2026-12-29)
Design exploration: the owner picks from pictures before anything is built, and built screens are
compared with the picture that was approved.
- D-19 to D-22: three directions before one build; the repo, not the design tool, holds the approved
  design; code from design tools is a picture; compare at the same size, without match percentages.
- D-10 gains the newer AI-look defaults (cream backgrounds, italic serif headlines, nested cards, labels
  above headings, and the fonts that replaced Inter).
- New skill `design-explore`. `design-brief` now stops for the brief, then for the spec, with exploration
  between. `design-review` works from the approved image.
- New `scripts/compare-screens.sh`: one HTML page with side by side, slider and difference views. Refuses
  to call different screen sizes comparable.
- New packs `openpencil` and `impeccable` (detector only), both tested by hand at pinned versions.
- DESIGN_SPEC gains an Approved designs table; REPORT and PROJECT templates updated to match.
- Fixed: README and the `design-reviewer` role still said D-1 to D-14, so the reviewer was never pointed
  at D-15 to D-18.

## 0.3.0 (2026-12-17)
**Breaking:** M-5 now forbids every git write by agents (commit, push, merge, rebase, reset, stash,
tag, branch create or delete), on any branch. Agents end each report with the exact commands and the
owner runs them. Replaces the 0.1 allowance to commit on an agent branch. Owner's decision after an
agent committed on his machine.
- CORE: R-31 and M-5 index lines, a new "Never, at all" list, report item 9 is now "Commands for the
  owner". REPORT template and `ship` skill updated to match.

## 0.2.2 (2026-12-17)
- D-15 to D-18: say it once and one control per job; walk every screen with real edge data (dates in
  another year, quantity 1, missing fields); actions where the platform puts them; review the spec
  before the code. Found on Fridgy, where five Food detail issues came from the spec, not the code.
- `design-review` gains a spec mode; `design-brief` runs the walkthrough before the gate.

## 0.2.1 (2026-12-17)
- `security.yml`: the secret-scan job now has `pull-requests: read`. Without it gitleaks-action failed
  on every pull request with "403 Resource not accessible by integration" before scanning anything
  (found on Fridgy PR #12).

## 0.2.0 (2026-12-17)
Design system, aimed at landing a design in a few rounds without the generic "AI look".
- New `core/DESIGN.md`: D-1 to D-14. Brief before pixels, the spec as the only source of tokens,
  platform conventions, reference screen first, screenshots every round, no self-grading, two rounds
  then fix the spec, every state, accessibility floor, an AI-slop ban list, copy and motion rules,
  corrections recorded in a Taste log, and the line between polish and design change.
- M-17 now allows polish that uses only existing tokens and components (details in D-14).
- New skills `design-brief` and `design-review`; new role `design-reviewer`.
- New template `DESIGN_BRIEF.md`; `DESIGN_SPEC.md` rewritten (references, anti-references, contrast
  table, states, Taste log; section order follows Google's DESIGN.md format).
- New `scripts/check-design-tokens.sh`: lists raw colors in UI code outside the theme file.
- Report gains a design item (screenshots, polish made, design changes proposed, Taste log).
- Packs catalog: 18 design tools and component libraries reviewed, with cost, license and fit.
- Installer copies `scripts/` into `.agents/framework/scripts/`, and `--update` no longer re-adds a CI
  workflow the project removed (it refreshes only framework-managed workflows that exist).

## 0.1.1 (2026-12-17)
- Installer: a second backup is named `<file>.<timestamp>.bak`, so `*.bak` in .gitignore still
  covers it. Found while installing into Fridgy, which already had a `CLAUDE.md.bak`.

## 0.1.0 (2026-12-17)
First agent-neutral release, built from the CS180 framework (ClaudeCodeRules) and the Fridgy rules.
- AGENTS.md is the single entry point for every agent; CLAUDE.md imports it, Gemini CLI is pointed at it.
- Core rules: R-1 to R-41 (CS180, adds R-41 "label what could not be run"), M-1 to M-17 (multi-agent,
  generalized from Fridgy), SEC-1 to SEC-18 (security, generalized; adds SEC-15 untrusted content,
  SEC-16 MCP, SEC-17 CI gates, SEC-18 safe defaults), MCP-1 to MCP-9.
- Skills in the open Agent Skills format: the 9 CS180 skills plus verify, ship, security-review,
  onboard-project, init-project, release-check. The old Claude-only slash commands became skills.
- Reviewer roles: code-reviewer, security-reviewer, accessibility-auditor, reality-checker.
- Templates: PROJECT, TASK_BRIEF, REPORT, REVIEW_CHECKLIST, DEBUG_LOG, ADR, DESIGN_SPEC.
- Packs: expo-firebase, github-mcp, promptfoo (active); catalog of reviewed tools and MCP servers.
- CI: verify and security GitHub Actions workflows, pre-commit secret hook.
- Installer with install and update modes; the managed AGENTS.md block updates without touching the
  Project section.
