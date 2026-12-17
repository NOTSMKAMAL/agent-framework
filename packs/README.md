# Pack catalog

Packs add stack- or service-specific knowledge on top of the core. The core stays the same for every
project; packs are opt-in per project (`install --packs a,b`).

**Status:**
- **active**: written, vetted, installed when selected.
- **available**: vetted enough to use; write the pack folder the first time a project needs it.
- **skipped**: evaluated and not recommended right now (reason given). Re-evaluate if the situation
  changes.

Every MCP server also follows `core/MCP_POLICY.md`. "Free" means free for a solo developer as of the
review date; recheck before relying on it.

Last reviewed: 2026-12-17.

## Standards the framework is built on
| Standard | What it gives us | Link |
|---|---|---|
| AGENTS.md | One instruction file read by Codex, Cursor, Copilot, Gemini CLI (with one setting), Jules, Aider, Windsurf, Zed, Amp and others. Claude Code reads it directly when there's no CLAUDE.md, or through an `@AGENTS.md` import. | https://agents.md |
| Agent Skills (SKILL.md) | Portable skills. Codex, Gemini CLI, Cursor and VS Code read `.agents/skills/`; Claude Code reads `.claude/skills/`. | https://agentskills.io |
| Model Context Protocol | How agents connect to external tools and data. | https://modelcontextprotocol.io |

## Stack packs
| Pack | Status | Use when | Notes | Link |
|---|---|---|---|---|
| expo-firebase | **active** | React Native / Expo app on Firebase (Auth, Firestore, Cloud Functions) | Written from Fridgy. | `packs/expo-firebase/` |
| svelte | available | Svelte / SvelteKit projects | Svelte ships its own AGENTS.md snippet, MCP server (docs plus static analysis that catches common AI mistakes), skills and subagents, with plugins for Claude Code, Codex CLI, Cursor, Copilot CLI and others. Use theirs inside the pack; don't rewrite it. | https://svelte.dev/docs/ai/overview |
| nextjs | available | Next.js web apps | Write when the first Next.js project starts. | — |
| python | available | Python services, scripts, ML | Write when needed (ruff, mypy or pyright, pytest, uv). | — |

## Quality and testing packs
| Pack | Status | Use when | Notes | Link |
|---|---|---|---|---|
| security-ci | **active** | Every project | GitHub Actions: verify (install from lockfile, test, lint, types) and security (gitleaks secret scan, dependency audit), plus a local pre-commit secret-scan hook. In `ci/`. gitleaks-action needs no license key for personal-account repos; an organization repo needs a (free) key. | `ci/` |
| promptfoo | **active** | Any app with an LLM feature (chat, summaries, AI guides) | Open-source (MIT) evals and red-teaming for prompts, agents and RAG; runs locally; CI integration. Use before shipping any AI feature. | https://github.com/promptfoo/promptfoo |
| impeccable | available | Any app with a UI | Apache-2.0 design skills and commands (critique, audit, polish, harden, typeset and more) plus a deterministic "AI slop" detector (62 rules, no LLM or API key) that runs as a hook, in CI or on a URL. Strong fit with M-17 design locks. Supports Claude Code, Codex, Cursor, Gemini CLI, Copilot, Antigravity and more. Install with `npx impeccable install`. | https://github.com/pbakaus/impeccable |
| agency-agents | available (borrow, don't install) | When you need an extra specialist role | MIT library of agent personas, with an installer for many tools. Installing hundreds of personas floods context with conflicting instructions. Borrow one role at a time into `agents/`, rewritten to follow these rules. Our four reviewers were written this way. | https://github.com/msitarzewski/agency-agents |

## MCP server packs
| Pack | Status | Use when | Security notes | Link |
|---|---|---|---|---|
| github-mcp | **active** | Every project hosted on GitHub | Official, MIT. Remote (OAuth) or local (Docker). Use `--read-only` and narrow `--toolsets` by default (MCP-2). Token scopes minimal, one token per project. | https://github.com/github/github-mcp-server |
| sentry-mcp | available | Apps in production with Sentry | Remote over OAuth; scope to one project's URL (MCP-4). Check Sentry's free tier before relying on it. | https://mcp.sentry.dev |
| stripe-mcp | available | Apps that take payments | Best security model reviewed: OAuth or agent API keys, Dashboard approval for refunds and money movement, sandbox environments. Keep client tool approval on and don't combine with other write servers (MCP-6, MCP-7). From 2027-01-11 Stripe MCP stops accepting full-access secret keys and non-agent restricted keys; use OAuth or agent API keys. Agents use sandbox only (MCP-5). | https://docs.stripe.com/mcp |
| figma-mcp | available | Only if designs live in Figma | Works with nearly every agent (Claude Code, Codex, Cursor, Antigravity, VS Code and more). Pricing per seat type not stated on the catalog page; check before relying on it. | https://www.figma.com/mcp-catalog/ |
| aws-mcp | available | Projects deployed on AWS | Open-source suite (60+ servers). Start with the read-only Documentation server. Local servers keep credentials on your machine; remote ones use IAM. Least-privilege IAM role per project. | https://awslabs.github.io/mcp/ |
| mcp-atlassian | **skipped** | — | Jira and Confluence aren't used (tasks live in Notion). It is community-maintained and not an official Atlassian product, so it would hold API tokens outside Atlassian's control (MCP-8). Revisit only for a job or team that uses Jira. | https://github.com/sooperset/mcp-atlassian |

## Memory and context
| Pack | Status | Reason | Link |
|---|---|---|---|
| openviking | **skipped** | AGPLv3 core (copyleft obligations if built into a published service); needs an embedding model plus a vision model and API keys; desktop app in beta; benchmark claims are self-reported. The framework's memory is the repository itself (AGENTS.md, specs, ADRs), which is free and reviewable. Revisit if a project needs agent memory across many repositories. | https://github.com/volcengine/OpenViking |
