# MCP policy (MCP-1 to MCP-9)

MCP servers give agents real access to real systems (repos, error trackers, payments, cloud).
Treat each one like a new teammate with keys: least privilege, scoped, reviewed. SEC-16 points here.

- **MCP-1 Allowlist per project.** Only servers listed in Project → MCP servers may be connected
  for this repo, each with its scope (read-only or read-write) and reason. Anything else needs the
  owner's approval first. The pack catalog (`packs/README.md`) records which servers are vetted.
- **MCP-2 Read-only by default.** Use the server's read-only mode or a read-only toolset when it has
  one (the GitHub MCP server's `--read-only`, for example). Enable write tools for one task at a time,
  with the owner's approval.
- **MCP-3 OAuth over pasted tokens.** Prefer OAuth. When a token is unavoidable: least scope, one
  token per project, stored in an environment variable or secret manager, never in a config file in
  the repo (SEC-1), rotated on a schedule and immediately on exposure (SEC-4).
- **MCP-4 Narrowest scope.** Scope to one project, repository or organization when the server
  supports it (for example Sentry's project-scoped URL, GitHub toolsets).
- **MCP-5 Test or sandbox for money and production.** Payment servers run against sandbox or test
  mode only. Live mode, refunds, transfers and production writes are owner actions, never agent actions.
- **MCP-6 Tool approval stays on.** The client's per-call approval setting is never disabled for
  servers that can write.
- **MCP-7 Don't stack high-privilege servers.** Don't connect two servers that can write to important
  systems in the same session (for example a payments server and a repo-write server) without the
  owner's approval: one server's output could steer the other (SEC-15).
- **MCP-8 Prefer official servers.** A community-maintained server needs the owner's approval, a
  pinned version, and a look at what it sends where. Its tokens are at the mercy of its maintainers.
- **MCP-9 Config in the repo is credential-free.** Checked-in MCP config (`.mcp.json`,
  `.vscode/mcp.json`, `.codex/config.toml`, `.gemini/settings.json`) references environment
  variables, never values.
