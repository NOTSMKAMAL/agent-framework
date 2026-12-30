---
name: static-analysis-gate
description: Run linters, type checkers, and security pattern checks as a hard merge gate, with stricter thresholds for AI-generated code. Use before declaring any change done and when setting up a new project.
---

# Static Analysis Gate (S-8)

Static analysis finds defects without running the code, over the whole space of possible
behaviors. Testing checks some paths concretely with high precision. They are
complementary: static triage → targeted tests → regression suite.

## The gate
Lint and type errors are **blocking**, same as a failed build. Warnings are advisory but
must be reported.

**Never suppress to pass** (R-15): no `eslint-disable`, `# type: ignore`, `@ts-ignore`,
`# noqa`, `--no-verify`, skipped tests, or widening a type to `any`/`object`. A gate the
agent can turn off is not a gate. If a rule is genuinely wrong for this codebase, change
the shared config as its own reviewed commit, with justification.

## Stricter rules for generated code
Same codebase, two thresholds — generated code is held to the tighter one:

| Check | Human-written | Generated |
|---|---|---|
| cyclomatic complexity | ≤ 10 | ≤ 5 |
| function length | ≤ 100 lines | ≤ 20 lines |
| explicit `any` | warn | error |
| magic numbers | warn | error |
| parameter count | ≤ 5 | ≤ 3 |

Rationale: models default to mega-functions and untyped escapes. A four-parameter function
is already a signal that it is doing several jobs.

## What to run
If `verify` already ran lint and types on this exact state, cite it (U-3) and run only what it didn't cover.
- **Python**: `ruff` (lint + format), `mypy`/`pyright` (types), `bandit` or `semgrep` (security).
- **JS/TS**: `eslint`, `tsc --noEmit`, `semgrep`.
- Whatever the repo already configures — read `package.json` / `pyproject.toml` first (R-4).

## AI-specific checks
- **Hallucinated imports** — verify every new dependency and API actually exists (R-10, R-12).
- **Outdated APIs** — training data skews old; check the installed version's docs.
- **Weak randomness** (CWE-330) — the single most common finding in studies of
  Copilot-generated code merged into real projects.
- **Hardcoded secrets** (CWE-798) — scan the diff before staging (R-36).
- **Injection** (CWE-89/94) — no string-built SQL, shell, or HTML from untrusted input.
- **Excessive agency** — no broad file, network, or shell permissions beyond the task.

## Limits
Linters catch structure and pattern, not semantic correctness. Lint-clean code can still be
wrong. The gate is necessary, not sufficient — it never replaces tests or review.
