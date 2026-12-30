# Usage rules (U-1 to U-4)

The goal is more accepted work per week of subscription, not fewer tokens. A cheap answer that needs a
redo costs more. These rules never outrank correctness, security or approvals.

Where usage goes: every request re-sends the whole conversation, so a long session costs more on every
step. Session length and big tool outputs matter far more than the size of these instructions.

- **U-1 One task per session.** Unrelated work starts a new session. To continue a task later or in another
  agent, write a handoff (`templates/HANDOFF.md`, about 25 lines) that points to files instead of
  copying them. Don't restart in the middle of a task just to be tidy: relearning costs more.
- **U-2 Fetch narrowly, report by exception.** Changed files and stats before a full diff; search before
  opening; the relevant lines before the whole file. Use quiet flags for passing runs and report counts.
  Failures, warnings and security findings are always shown in full. If a result was cut off, say so
  and read the rest before drawing a conclusion. Never hide an exit code (`cmd | tail` does).
- **U-3 Reuse check results only while nothing changed.** A result counts for the exact state it ran on. Any
  later edit to code, tests, configuration, dependencies or environment cancels it; a docs-only edit
  cancels only docs checks. Say when a result is reused. If unsure, run it again. Reviewers never
  reuse the author's results.
- **U-4 Choose model and effort at the start.** Start at the standard model and medium effort. Go to the
  strongest model for security reviews, architecture, data migrations, and any bug that survived one
  honest attempt. Changing the model mid-session can throw away the cache, so prefer a new
  session with a handoff. Use one agent by default; add one for an independent review (M-16) or for
  separate investigations. Give it the criteria, the diff and the risks, not the whole conversation.

## Settings the installer adds (reviewed 2026-12-29)
Written only if the project has no such file; otherwise the installer prints what to add.

| File | Setting | Effect |
|---|---|---|
| `.claude/settings.json` | `model: sonnet` | Sessions start on Sonnet. Use `/model opus` for the work U-4 names; the security reviewer already uses it |
| | `autoCompactWindow: 150000` | Summarizes the session near 150K tokens instead of about 400K |
| | `bashOutputMaxChars: 10000` | Longer *successful* output is saved to a file the agent can search, with a short preview. Failed commands have their own limit and aren't affected. Needs Claude Code 2.1.261 or later |
| `.codex/config.toml` | `model_reasoning_effort = "medium"` | Codex loads this file only in projects you've trusted |
| | `model_auto_compact_token_limit = 150000` | Same idea as above |

If compaction loses something important, raise the number to 200000 for that project; don't remove it.

## For the owner
- Claude Code: `/usage` shows both limits, what used them, and suggested fixes. `/clear` between unrelated
  tasks costs nothing; `/context` shows what is loaded.
- Codex: the usage page in settings.
- Pace: (weekly % left − 10) ÷ working days until reset = what to spend today.
- Worth a new rule only if a failure happened more than once and a script or an existing skill can't
  prevent it.

Sources: https://code.claude.com/docs/en/costs, https://code.claude.com/docs/en/settings-reference,
https://learn.chatgpt.com/docs/config-file/config-reference
