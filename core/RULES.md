# Multi-agent rules (M-1 to M-17)

These extend the CS180 rules (R-1 to R-41, `reference/CS180.md`) for repositories where more than
one agent works, sometimes at the same time. The project's AGENTS.md (**Project → Team**) says who
the owner and agents are, and what each agent's lane is. Rule IDs never change or get reused.

## Branches and folders
- **M-1 Branch names carry the agent.** `<agent>/<short-task>`, for example `codex/fix-scanner`,
  `gemini/home-layout`, `claude/security-review`, `cursor/list-screen`. One task per branch;
  branches are short-lived. A human's branches use the owner's handle.
- **M-2 Start from an up-to-date default branch.** The owner pulls it and creates the branch (M-5).
  Nothing is ever committed directly to the default branch (`main` unless Project says otherwise).
- **M-3 One working folder per agent working at the same time.** When two agents code in parallel,
  each gets its own `git worktree` of the repository. Never switch branches, edit files or run git
  commands in another agent's folder. Install dependencies in your own folder.
- **M-4 No file overlap between open branches.** Before editing, list the files touched by other
  agents' open branches (`git diff --name-only <default>...<branch>`). If your task needs one of
  them, stop and report; do not edit it.
- **M-5 The owner runs every git write.** Agents never run a git command that changes the
  repository or the remote: no commit, push, merge, rebase, reset, stash, tag, cherry-pick or branch
  creation or deletion, on any branch, even when the environment allows it and even to "save work".
  Read-only git is fine (`status`, `diff`, `log`, `branch --show-current`, `ls-files`). To start a
  task, ask the owner to run `git switch -c <agent>/<task>`. To finish, end the report with the exact
  commands for the owner to run (`git add -- <files>`, `git commit -m "<message>"`,
  `git push -u origin <branch>`). Changed 2026-12-17 by the owner; it replaces the earlier allowance to
  commit on an agent branch.

## Lanes
- **M-6 Stay in your lane.** The Project section defines lanes (for example: one agent writes code,
  one designs outside the repo, one plans and reviews). Files that mix lanes go to whichever agent
  the brief names, and the brief lists the exact files.
- **M-7 Report, don't fix, the other lane.** Describe the issue with file and line in your report.
- **M-8 Don't touch changes you didn't make.** Uncommitted changes you did not make are left
  alone: no revert, stash, format or commit. List them in your report.

## Tasks and handoffs
- **M-9 The brief matches the level** (levels are defined once, in the core block under "Size the task
  first"). Small: none. Normal: a few lines in the reply (task, files, acceptance criteria), then carry
  on. Risky: the full brief (`templates/TASK_BRIEF.md`, skill `spec-first`), then stop for approval. A
  brief the owner already wrote counts at any level. Changed in 1.0.0; it used to require a brief and
  approval for every task.
- **M-10 Gate 1 applies to every Risky task.** Stop for the owner's approval before editing, however
  small the edit.
- **M-11 The report matches the level** (`templates/REPORT.md`): short form for Small and Normal, full form
  for Risky. Both always state what was verified, what wasn't, the security line and the commands for
  the owner (M-5). Changed in 1.0.0; it used to require all nine sections every time.
- **M-12 Keep the Project section true.** If your change alters architecture, commands, known-issue
  status or how to run the app, update the Project section of AGENTS.md in the same branch.

## Environment and checks
- **M-13 Use the project's declared toolchain.** Runtime versions come from Project → Environment
  (and files such as `.node-version` or `.python-version`). Install from the lockfile (`npm ci`,
  `pip install -r` with hashes, `uv sync --frozen`) unless the task is a dependency change.
- **M-14 Run the Project's verify commands before "done".** Report each result. Never claim an
  unrun check passed (R-11).

## Changing rules
- **M-15 Rules change only with the owner's approval.** Framework-wide changes are made in the
  framework repository and arrive by `install --update`; nobody edits the managed block in a
  project. A project-only exception goes in Project → Rule overrides, with the reason.

## Escalation and review
- **M-16 A second agent reviews escalations and sensitive paths.** Two cases: (a) the author has
  failed 3 times on the same problem (R-29), and the owner hands it to another agent with the
  attempts and evidence; (b) a branch touches a sensitive path (SEC-14) and needs a security review
  before merge. The reviewer is never the author, reads the diff without editing it, and sends
  fixes back to the author (M-7). Project → Team names who reviews.

## Design
- **M-17 The design spec is locked.** If the project has a design spec (Project → Design), it is
  the only source for visual decisions once the owner marks it LOCKED. The theme in code matches its
  tokens exactly. Nobody invents colors, sizes, fonts, icons or layouts that are not in the spec; if
  something is missing, stop and ask. A visual change goes into the spec first, with approval.
  **Polish** that only uses what the spec already has is allowed without a spec change and is listed
  in the report; see D-14 in `core/DESIGN.md` for the exact line between polish and design change.
