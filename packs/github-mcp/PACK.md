# Pack: github-mcp

The official GitHub MCP server (MIT): https://github.com/github/github-mcp-server
It lets agents read repositories, issues, pull requests and CI runs. Used under `core/MCP_POLICY.md`.

## Defaults for this framework
- **Read-only** (MCP-2): the server's `--read-only` flag skips every write tool, even if a write tool
  is requested explicitly.
- **Narrow toolsets** (MCP-4): `context,repos,issues,pull_requests,actions` covers reviews and CI
  diagnosis. Add `code_security` or `dependabot` when doing security work. Never `all` by default.
- **Auth** (MCP-3): OAuth with the remote server where the client supports it. Otherwise a
  fine-grained personal access token limited to the project's repository, read-only permissions,
  with an expiry date; one token per project; kept in an environment variable, never in a file.

## Example: Claude Code, local server in Docker (`.mcp.json`, safe to commit)
```json
{
  "mcpServers": {
    "github": {
      "command": "docker",
      "args": ["run", "-i", "--rm",
               "-e", "GITHUB_PERSONAL_ACCESS_TOKEN",
               "-e", "GITHUB_TOOLSETS",
               "ghcr.io/github/github-mcp-server", "stdio", "--read-only"],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "${GITHUB_PAT_MYAPP}",
        "GITHUB_TOOLSETS": "context,repos,issues,pull_requests,actions"
      }
    }
  }
}
```
The token value comes from your shell environment (`GITHUB_PAT_MYAPP` here); the file holds only
the variable name (MCP-9). Check the server README for the current flags before first use.

## Other clients
Codex (`~/.codex/config.toml`), Gemini CLI (`.gemini/settings.json`), Cursor (`.cursor/mcp.json`)
and VS Code (`.vscode/mcp.json`) each have their own config format; follow the server README for
your client and keep the same rules: read-only flag, narrow toolsets, token from an environment
variable.

## When write access is needed
For one task (for example "open a PR"), the owner approves temporarily removing `--read-only`;
put it back afterward. Agents still never push to or merge the default branch (SEC-13, M-5).
