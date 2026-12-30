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

Last reviewed: 2026-12-17; design tools 2026-12-29.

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
| playwright, maestro | available | Automated screenshots and flows (web; mobile) | One command, `playwright screenshot` with the installed Chrome, is already used by `design-to-build` for web pages (tested at 1.66.1). Write the pack when a project needs automated flows. | https://playwright.dev, https://maestro.dev |
| promptfoo | **active** | Any app with an LLM feature (chat, summaries, AI guides) | Open-source (MIT) evals and red-teaming for prompts, agents and RAG; runs locally; CI integration. Use before shipping any AI feature. | https://github.com/promptfoo/promptfoo |
| agency-agents | available (borrow, don't install) | When you need an extra specialist role | MIT library of agent personas, with an installer for many tools. Installing hundreds of personas floods context with conflicting instructions. Borrow one role at a time into `agents/`, rewritten to follow these rules. Our four reviewers were written this way. | https://github.com/msitarzewski/agency-agents |

## Design (core rules: `core/DESIGN.md`; reviewed 2026-12-17, canvas tools 2026-12-29)
Third-party skills are instructions your agents will follow: read one before installing it (SEC-15),
install only the skills you need, and never let one override the D rules or a locked spec.

| Tool | Status | Use when | Notes | Link |
|---|---|---|---|---|
| openpencil | **active** (the design app) | Designing with the owner on a canvas (D-19, D-20) | MIT, free, local files. Its chat panel runs the owner's own Codex or Claude Code subscription. The command line reads and exports finished files. Tested at 0.19.0; the owner preferred its first design over the terminal-made ones. Young project (0.x). | `packs/openpencil/` |
| impeccable | **active** (detector only) | Checking HTML designs and web pages for AI-look patterns | Apache-2.0. Tested at 4.13.22. **Finds nothing in React Native code and exits 0**, so never use it as a pass there. The full skill is not installed: it keeps its own brief and spec files and picks directions from its own catalog. | `packs/impeccable/` |
| claude-design | available, optional | A one-off design when Claude usage is free that week | Included in Claude plans; shares their usage limits, and the owner found it heavy on them. Claude only, so the framework doesn't depend on it. Export the result into `docs/design/reference/`. | https://support.claude.com/en/articles/14604416-get-started-with-claude-design |
| paper | skipped | Only if openpencil fails on a real project | Hosted HTML canvas with MCP. Free plan: 100 tool calls a week, and one screen can take several; Pro from $16 a month billed yearly (checked 2026-12-29). | https://paper.design/pricing |
| pen-dev (formerly Pencil) | skipped | — | Free plan allows agent use on 5 days a month; Pro from $16 a month billed yearly (checked 2026-12-29). Not the same product as openpencil. | https://www.pen.dev/pricing |
| magicpath, magic-patterns, google-stitch | skipped | — | Hosted generators that overlap with the two packs above. From the owner's research; prices and limits not checked here. | — |
| emil-kowalski-skills | available, **recommended for Expo apps** | Motion, gestures, sheets, haptics | MIT. Install only what you need: `animate-expo` (React Native/Expo), `review-animations`, `break-ui` (worst-case data), `learn-taste` (corrections → DESIGN.md rules, same idea as D-13). Example: `npx skills add emilkowalski/skills --skill animate-expo`. | https://github.com/emilkowalski/skills |
| cook | borrowed | Visual builds that must match references | MIT. Its reference → stills → fresh critic → owner approval loop became D-4 to D-7. Its own skill targets Three.js, films and games, and expects long runs; not installed. | https://github.com/Leonxlnx/cook |
| google-design-md | borrowed (format) | Any project with a design spec | Apache-2.0, alpha. Tokens in YAML front matter plus fixed sections; CLI `lint` (broken references, WCAG contrast of component pairs), `diff`, `export` (Tailwind, W3C tokens; no React Native export). `templates/DESIGN_SPEC.md` follows its section order; adopting the full format is optional while it's alpha. | https://github.com/google-labs-code/design.md |
| designer-skills (Owl-Listener) | borrow | Critique, platform audit, handoff | MIT. Nine plugins, 90+ skills; `ui-design:platform-audit` (iOS/Android conventions), `visual-critique`, `design-ops:handoff`. Too many to install wholesale; borrow one at a time. | https://github.com/Owl-Listener/designer-skills |
| ui-ux-pro-max | available | Starting a new app's visual direction | MIT. Searchable database of styles, palettes, font pairings and per-stack guidance (includes React Native, SwiftUI, Flutter); Python script. Useful in `design-brief` to propose options; long SKILL.md (about 650 lines). | https://github.com/nextlevelbuilder/ui-ux-pro-max-skill |
| mobbin-mcp | available (**paid**) | Grounding designs in real app screens and flows | Official remote MCP over OAuth, read-only tools, 600k+ screens. Needs Mobbin Pro (about $10/month billed yearly as of 2026-12) or Team; a free account can't connect. Usage is metered in AI credits. Follow MCP-1 to MCP-4. | https://mobbin.com/mcp |
| dimensional-drawing | skipped for now | Component spec sheets for handoff | Apple-style dimensional drawings of a component. Nice handoff artifact; not needed while one agent builds from the spec. | https://github.com/enesozturk/dimensional-drawing |
| open-design | available (**fallback**) | If openpencil stops working out | Apache-2.0 local design workspace with a Windows app that drives your existing coding agents and switches between Claude Code and Codex. Outputs HTML/CSS. Whether elements can be dragged by hand wasn't confirmed. | https://github.com/nexu-io/open-design |
| penpot | skipped | — | MPL-2.0 open-source Figma alternative with an MCP server and design tokens. Compared again 2026-12-29: openpencil was chosen as the design tool because its command line works on local files. | https://github.com/penpot/penpot |
| awesome-design-md | skipped | Web projects that want a known brand's look | MIT collection of 84 DESIGN.md files extracted from brand websites; no mobile apps. Copying a brand's identity is a reference, not a design. | https://github.com/VoltAgent/awesome-design-md |
| awesome-design-systems | reference only | Looking up a mature design system | Unlicense link list (~160 systems, including Apple and Material). | https://github.com/alexpate/awesome-design-systems |

### Component libraries (all **web React**; none run in React Native)
| Library | Cost | Verdict |
|---|---|---|
| React Bits (https://reactbits.dev) | Free (238 components) plus an unspecified Pro | Web only. Skip for mobile; fine for a web landing page. |
| Animate UI (https://animate-ui.com) | Not stated on the site | Web (Motion, shadcn/Radix). Skip for mobile. |
| Skiper UI (https://skiper-ui.com) | 24 free; premium $129 one-time | Next.js + Tailwind. Skip for mobile. |
| BoardUI (https://www.boardui.com) | Free MIT starter; Pro $179–$449 one-time | Web dashboards and AI UIs. Skip for mobile. |
| Bencho (https://bencho.dev) | Not stated on the home page | Web micro-interactions. Skip for mobile. |
| affectUI (https://www.affectui.com) | 75 free (MIT); Pro from $249 one-time | Web AI/SaaS UIs. Skip for mobile. |

## MCP server packs
| Pack | Status | Use when | Security notes | Link |
|---|---|---|---|---|
| github-mcp | **active** | Every project hosted on GitHub | Official, MIT. Remote (OAuth) or local (Docker). Use `--read-only` and narrow `--toolsets` by default (MCP-2). Token scopes minimal, one token per project. | https://github.com/github/github-mcp-server |
| sentry-mcp | available | Apps in production with Sentry | Remote over OAuth; scope to one project's URL (MCP-4). Check Sentry's free tier before relying on it. | https://mcp.sentry.dev |
| stripe-mcp | available | Apps that take payments | Best security model reviewed: OAuth or agent API keys, Dashboard approval for refunds and money movement, sandbox environments. Keep client tool approval on and don't combine with other write servers (MCP-6, MCP-7). From 2027-01-11 Stripe MCP stops accepting full-access secret keys and non-agent restricted keys; use OAuth or agent API keys. Agents use sandbox only (MCP-5). | https://docs.stripe.com/mcp |
| figma-mcp | available | Only if designs live in Figma | Works with nearly every agent (Claude Code, Codex, Cursor, Antigravity, VS Code and more). The owner may qualify for Figma's free student plan; it is meant for educational use, so check its terms before using it on a commercial app (not checked here). | https://www.figma.com/mcp-catalog/ |
| aws-mcp | available | Projects deployed on AWS | Open-source suite (60+ servers). Start with the read-only Documentation server. Local servers keep credentials on your machine; remote ones use IAM. Least-privilege IAM role per project. | https://awslabs.github.io/mcp/ |
| mcp-atlassian | **skipped** | — | Jira and Confluence aren't used (tasks live in Notion). It is community-maintained and not an official Atlassian product, so it would hold API tokens outside Atlassian's control (MCP-8). Revisit only for a job or team that uses Jira. | https://github.com/sooperset/mcp-atlassian |

## Memory and context
| Pack | Status | Reason | Link |
|---|---|---|---|
| openviking | **skipped** | AGPLv3 core (copyleft obligations if built into a published service); needs an embedding model plus a vision model and API keys; desktop app in beta; benchmark claims are self-reported. The framework's memory is the repository itself (AGENTS.md, specs, ADRs), which is free and reviewable. Revisit if a project needs agent memory across many repositories. | https://github.com/volcengine/OpenViking |
