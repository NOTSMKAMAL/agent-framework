---
name: init-project
description: Set up a brand-new project with this framework, including the Project section of AGENTS.md, verify commands, CI gates and a safe .gitignore, before any feature code. Use when starting a new app or repository.
---

# Start a new project

Goal: the first feature is built on a repo that already has working gates. Nothing ships before
tests, lint, types, secret scanning and dependency audit run in CI.

## Ask the owner (one round, then build)
1. What is it, and who is it for? (one paragraph)
2. Stack: which pack(s) from `.agents/framework/packs/README.md`? If none fits, which language,
   framework and runtime version?
3. Team: which agents, which lanes, who reviews security (M-6, M-16)?
4. Will it handle user accounts, personal data, payments or AI features? (decides sensitive paths
   and which packs apply)
5. Is there a design spec yet? (M-17) If the project has a UI and no spec, run `design-brief`
   before any screen is built (D-1).

## Build, in this order
1. Branch `<agent>/init` (M-1).
2. Fill the Project section of AGENTS.md from `templates/PROJECT.md` with the answers.
3. `.gitignore` covering secrets (`.env*` except `.env.example`, emulator secret files, key files),
   build output and dependencies. Verify with `git check-ignore -v` (SEC-3).
4. `.env.example` listing variable **names** only.
5. Scaffold the stack the pack describes, with one passing test, lint and type check configured.
6. CI in `.github/workflows/` (the installer adds both files): verify workflow (install from lockfile, test, lint, types) and
   security workflow (secret scan, dependency audit). Pin action versions (SEC-12).
7. Ask the owner to protect the default branch on the host (require the CI checks to pass, no direct
   pushes). Agents can't and shouldn't change repo settings (SEC-13).
8. Run `verify`. Report.
