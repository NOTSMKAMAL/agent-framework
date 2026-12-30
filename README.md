# agent-framework

One engineering framework for every AI coding agent (Claude Code, Codex, Gemini, Cursor, Copilot and
any other that reads AGENTS.md or Agent Skills), for new and existing projects. It is built from
CS 180 (Introduction to Software Engineering, UC Riverside) and *Software Engineering at Google*,
extended with multi-agent and security rules learned on a real app.

It optimizes for changes that are correct, in the right place, secure, and verified by evidence,
so today's change doesn't make next month's expensive.

## What's inside
```
core/CORE.md          The always-read rules. Installed as the managed block at the top of a
                      project's AGENTS.md, so every agent sees it before anything else.
core/RULES.md         Multi-agent rules M-1 to M-17 (full text).
core/SECURITY.md      Security rules SEC-1 to SEC-18 (full text).
core/MCP_POLICY.md    Rules for connecting MCP servers (MCP-1 to MCP-9).
core/USAGE.md         Usage rules U-1 to U-4, and the settings that keep sessions short.
core/DESIGN.md        Design rules D-1 to D-22: brief first, the owner designs in a design app, no AI-slop
                      defaults, built screens compared with the finished design, corrections kept in
                      a Taste log.
reference/CS180.md    Full CS180 framework: R-1 to R-41, workflow, quality, testing, architecture,
                      debugging, git, structural oracles, Definition of Done.
reference/SOURCES.md  Which lecture each rule comes from.
skills/               18 skills in the open Agent Skills format (SKILL.md).
agents/               Reviewer roles: code, security, accessibility, design, reality check.
templates/            PROJECT (the per-repo half of AGENTS.md), TASK_BRIEF, REPORT,
                      REVIEW_CHECKLIST, DEBUG_LOG, ADR, HANDOFF, DESIGN_BRIEF, DESIGN_SPEC, CHAT_START
                      (questions for a chat app), CANVAS_RULES (pasted into the design app),
                      and agent-settings (usage defaults for Claude Code and Codex).
scripts/              check-design-tokens.sh (raw colors outside the theme file),
                      compare-screens.sh (approved image versus built screen, one HTML page).
packs/                Opt-in stack and service knowledge, plus a catalog of every tool and MCP
                      server reviewed (active, available, skipped, with reasons).
ci/                   GitHub Actions (verify, security) and a pre-commit secret hook.
install/              Installer (install and update) for macOS, Linux, WSL and Windows.
```

## A new project, start to finish
| Step | Where | What you do | What you get |
|---|---|---|---|
| 1. Decide | Any chat app | Attach `templates/CHAT_START.md`, say what you want, answer questions | Project brief, design brief, first design prompt |
| 2. Design | OpenPencil | Paste the prompt, attach images you like and one to avoid, edit by hand until it's finished | One design file per screen |
| 3. Set up | Terminal | Run the installer, save the briefs, ask for **init-project** | A repo with working checks |
| 4. Build | Terminal | "The design is finished. Use design-to-build." Approve once, then compare | The built screen beside your design |
| 5. Review | Terminal, a different agent | Ask for **design-review** | Findings, then the next screens |

You run every git command. No screens? Skip steps 2 and 5. Setup of the design app: `packs/openpencil/PACK.md`.

## How a project uses it
After installing, a project has:
```
AGENTS.md                 managed core block (top) + Project section (yours, below)
CLAUDE.md                 "@AGENTS.md": Claude Code loads the same rules
.gemini/settings.json     Gemini CLI reads AGENTS.md
.agents/framework/        pinned copy of this repo's core, reference, agents, templates, packs
.agents/skills/           skills for Codex, Gemini CLI, Cursor, VS Code
.claude/skills/           the same skills for Claude Code
.claude/agents/           reviewer roles as Claude Code subagents
.claude/settings.json     usage defaults, only if the project had none (core/USAGE.md)
.codex/config.toml        the same for Codex, only if the project had none
.github/workflows/        verify.yml, security.yml
.githooks/pre-commit      blocks secret files; runs gitleaks if installed
```
Every agent reads AGENTS.md, so every agent gets the same rules. Skills load only when a task
matches them, which keeps context small.

## Install
**Windows (PowerShell, needs Git for Windows):**
```powershell
cd C:\path\to\agent-framework
.\install\install.ps1 C:\path\to\project --packs expo-firebase,github-mcp,promptfoo
```
**macOS, Linux, WSL, Git Bash:**
```bash
./install/install.sh /path/to/project --packs expo-firebase,github-mcp,promptfoo
```
Options: `--update` (refresh to this repo's version; keeps the Project section and remembers the
packs), `--no-ci` (skip workflows and hook), `--dry-run` (show what would happen).

Then:
1. `git status` in the project and review every change. Replaced files are backed up as `*.bak`.
2. Fill in the Project section of AGENTS.md. Easiest: ask an agent to run the
   **onboard-project** skill (existing code) or **init-project** (new project).
3. Enable the secret hook once per clone: `git config core.hooksPath .githooks`
4. Commit on a branch and merge once CI is green. Protect the default branch on GitHub so the
   verify and security checks must pass before merging.

## Daily use
- Every task has a level. **Small** (nothing the program does changes): just done. **Normal**: a short brief
  in the reply, then the work. **Risky** (accounts, money, user data, dependencies, schemas, more than 3
  modules): full brief, and the agent waits for your approval.
- Reports match the level: short for Small and Normal, full for Risky (template `REPORT.md`).
- One task per session. To continue later or in another agent, ask for a handoff (template `HANDOFF.md`).
- Changes to sensitive paths get a **security-review** by a different agent before merge.
- New look or new screen: design it in OpenPencil, then **design-to-build** in the terminal. Agents in the
  terminal don't draw designs. Install the `openpencil` pack (and `impeccable` for websites).
- Before a release: skill **release-check**.
- Cite rules by ID to correct behavior: "R-7, stay in scope", "SEC-2, don't print that".

## Updating the framework
Change rules here, never in a project's managed block (M-15). Bump `VERSION`, add a CHANGELOG
entry, commit, then run the installer with `--update` in each project. A project-only exception goes
in that project's Rule overrides table, with a reason.

## Adding a pack
Pick an entry marked *available* in `packs/README.md`, create `packs/<name>/PACK.md` (when to use,
commands, sensitive paths, security notes, setup), mark it *active*, bump the minor version.
