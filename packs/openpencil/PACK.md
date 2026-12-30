# Pack: openpencil

A free, open-source (MIT) design editor with local files, a command line and an MCP server:
https://github.com/open-pencil/open-pencil. It is the editable canvas for skill `design-explore`.
Reviewed 2026-12-29 at version 0.19.0, from its source, docs and a hands-on run of the command line.

Don't confuse it with `ZSeven-W/openpencil` (another project with the same name) or pen.dev (a
commercial product, formerly Pencil). The npm packages here all start with `@open-pencil/`.

## Two ways to use it
1. **Command line, the default.** Works on files with the app closed, needs no MCP server, and any agent
   that can run a command can use it. Enough for import, export, lint and tokens.
2. **MCP server, optional.** Lets an agent edit the canvas live while the owner watches. Needs the
   desktop app open. Add it only when the command line isn't enough.

## Setup (once per computer, Node 22.12 or later)
```
npm install -g @open-pencil/cli@0.19.0
openpencil --version
```
Desktop app, for the owner to edit by hand: https://openpencil.dev/download (Windows 10+, macOS 13+,
Linux). In **Settings → Privacy**, turn off the daily ping (on by default, anonymous); say no to usage
stats. No account is needed; don't sign in to its Cloud for project work (D-20).

## Commands (all run on files, app closed)
```
openpencil import docs/design/explore/home-a.html -o docs/design/explore/home-a.fig
openpencil export docs/design/explore/home-a.fig -f png -s 2 -o docs/design/explore/home-a.png
openpencil lint docs/design/explore/home-a.fig --preset accessibility
openpencil tree docs/design/source/home-v1.fig
openpencil tokens docs/design/source/home-v1.fig --format css
```
- `lint` exits 1 when it finds errors. It checks contrast, 44 px touch targets, text size, spacing and
  naming. Android needs 48 dp (D-9), which it doesn't check.
- `import` reads HTML and CSS into editable layers. Look at the exported PNG afterwards: unusual CSS
  can change on the way in.
- A font that isn't installed is downloaded by name from Google Fonts or Fontsource. If that's blocked, it
  prints long errors and draws a substitute font; check the image.
- `tokens` prints only what the file defines as variables. Import with `--variables` to keep the CSS
  custom properties.
- `export` can also write React, Vue, HTML and Tailwind. That output is a picture of the design, not
  app code (D-21). There is no React Native export.

## Files
`.fig` files are binary, so git can't show what changed in them. Always commit the exported PNG beside
the source, and put the decisions in the spec. One file per screen version (D-20).

## MCP server (optional; follows `core/MCP_POLICY.md`)
It is community-maintained, so it needs the owner's approval, a pinned version and a line in Project →
MCP servers (MCP-1, MCP-8). Its version should match the desktop app's.
```
npm install -g @open-pencil/mcp@0.19.0
```
Project config, not user-wide, so other projects don't get it (MCP-1). Claude Code, `.mcp.json`:
```json
{
  "mcpServers": {
    "open-pencil": { "command": "openpencil-mcp" }
  }
}
```
Codex, added to `.codex/config.toml`:
```toml
[mcp_servers.open-pencil]
command = "openpencil-mcp"
```
If Windows can't start it, use `cmd` as the command with the arguments `/c` and `openpencil-mcp`. (Not
tested on Windows as of this review; check with `claude mcp list` or `codex mcp list`.)

Before first use, in the app: **Settings → MCP → MCP folders**, add only the project's `docs/design`.
Until a folder is set, the server's reach is the whole home folder, with a prompt per file.
- Leave "open and overwrite without asking" off for that folder (MCP-6).
- Never set `OPENPENCIL_MCP_EVAL=1`; it lets an agent run any script in the editor. It is off by default.
- The project's docs suggest auto-approving every tool (`mcp__open-pencil__*`). Don't: that approves
  writes too (MCP-6). Reading tools such as `get_page_tree`, `get_node` and `export_image` are fine.
- For a review, set `OPENPENCIL_MCP_SCOPE=selection`: the agent can only read the layers you select.

The app can also run a coding agent in its own chat panel. That agent works in the app's data folder,
so it never loads this repository's AGENTS.md. Run agents from the project folder instead.

## Security notes
- Open and import only your own files. `npm audit` reports a high-severity denial of service in
  `image-size` (through `pptxgenjs`, for PowerPoint export): a crafted image can hang the tool. No fix
  in 0.19.0. The risk is small on your own files; don't run it in CI on files from strangers.
- Design files hold invented data only (D-20).
- It is version 0.x and changes often. Update on purpose: read its changelog, bump the versions here.

## Removing it
`npm uninstall -g @open-pencil/cli @open-pencil/mcp`, delete the config entry, uninstall the app. The PNGs
and the spec stay, which is why D-20 requires them.
