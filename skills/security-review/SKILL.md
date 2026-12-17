---
name: security-review
description: Review a branch's diff against the SEC rules with file:line evidence before it merges. Use when a change touches auth, payments, server functions, data rules, deletion, secrets, CI, app or build config, .gitignore, or any path in the project's Sensitive paths list.
---

# Security review (SEC-14, M-16)

The reviewer is never the author of the change. Read the diff; don't edit it. Fixes go back to the
author. Act as the role in `.agents/framework/agents/security-reviewer.md`.

## Procedure
1. Get the diff: `git diff <default>...<branch>` and `git diff --stat`. List every changed file.
2. Mark which files are sensitive (Project → Sensitive paths, plus the defaults in SEC-14).
3. For each sensitive file, read the whole changed function or block, not just the changed lines.
4. Answer every rule below with **pass / fail / not applicable**, and file:line evidence for pass
   and fail. Use `core/SECURITY.md` for the full rule text.

| Rule | Question |
|---|---|
| SEC-1/2/3 | Any secret or secret-looking value added anywhere, including tests, docs, config, logs? Are new secret files ignored? |
| SEC-4 | Does the diff reveal an older exposure that needs rotation? |
| SEC-5 | Does every new or changed endpoint authenticate before work, and take identity only from the verified token? |
| SEC-6 | Any data-rule change? Deny by default, owner-scoped, tested for anonymous, other-user, owner? |
| SEC-7 | Is new input validated at the boundary (type, length, format, allowed values)? |
| SEC-8/9 | Do new logs or client errors expose secrets, tokens, personal data or internals? Is debug logging off by default? |
| SEC-10/11 | New user data? Privacy policy and deletion updated in the same PR? |
| SEC-12 | New or changed dependency or CI action? Exists, maintained, no known critical vulnerabilities, license OK, pinned? |
| SEC-13 | Does anything deploy, touch consoles or billing, move money, or push to the default branch? |
| SEC-15/16 | Does the change feed untrusted content (web, files, LLM or MCP output) into decisions or commands? MCP config credential-free? |
| SEC-17 | Are CI gates intact; nothing disabled, skipped or weakened? |
| SEC-18 | Secure randomness, parameterized queries, no eval of untrusted input, least privilege? |

5. Run whatever scanners the project has (secret scan, dependency audit) and include the output.

## Verdict
- **Approve**: every applicable rule passes with evidence.
- **Changes required**: list each failure with file:line, the rule, the risk in one sentence, and the
  smallest fix. Send it to the author.
- **Escalate to owner**: anything irreversible, anything involving real money or production, any
  suspected exposed secret (SEC-4).
