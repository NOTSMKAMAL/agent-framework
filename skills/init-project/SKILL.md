---
name: init-project
description: Set up a brand-new project with this framework, including the Project section of AGENTS.md, verify commands, CI gates and a safe .gitignore, before any feature code. Use when starting a new app or repository.
---

# Start a new project

Goal: the first feature is built on a repo that already has working gates. Nothing ships before
tests, lint, types, secret scanning and dependency audit run in CI.

## Ask the owner (one round, then build)
Read `docs/PROJECT_BRIEF.md` and `docs/design/DESIGN_BRIEF.md` first if they exist (the owner's answers from the
chat, `templates/CHAT_START.md`). Ask only what they don't answer.
1. What is it, and who is it for? (one paragraph)
2. Stack: which pack(s) from `.agents/framework/packs/README.md`? If none fits, which language,
   framework and runtime version?
3. Team: which agents, which lanes, who reviews security (M-6, M-16)?
4. Will it handle user accounts, personal data, payments or AI features? (decides sensitive paths
   and which packs apply)
5. If the project has a UI: is there an approved brief and a finished design file? If not, set up the repo
   anyway, build no screens, and say what's missing (D-1, D-19). If so, the first screen goes through
   `design-to-build`.

## Build, in this order
1. Branch `<agent>/init` (M-1).
2. Fill the Project section of AGENTS.md from `templates/PROJECT.md` with the answers.
3. `.gitignore` covering secrets (`.env*` except `.env.example`, emulator secret files, key files),
   build output and dependencies. Verify with `git check-ignore -v` (SEC-3).
4. `.env.example` listing variable **names** only.
5. Scaffold the stack the pack describes, with one passing test, lint and type check configured. For Node,
   pin the version in `.node-version` and name the scripts `lint`, `typecheck`, `test` and `build`: CI runs
   those names and warns about any it can't find.
6. CI in `.github/workflows/` (the installer adds both files): verify workflow (install from lockfile, test, lint, types) and
   security workflow (secret scan, dependency audit). Pin action versions (SEC-12).
7. Ask the owner to protect the default branch on the host (require the CI checks to pass, no direct
   pushes). Agents can't and shouldn't change repo settings (SEC-13).
8. Run `verify`. Report.
