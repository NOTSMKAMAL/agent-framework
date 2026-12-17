# Changelog

Versions follow semver: a MAJOR bump changes or removes a rule ID or a file projects rely on; MINOR
adds rules, skills or packs; PATCH fixes wording. Rule IDs are never reused.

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
