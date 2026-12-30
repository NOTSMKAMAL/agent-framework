# Pack: openpencil

The design app (D-19): a free, open-source (MIT) visual editor with a chat panel that runs the owner's own Claude
Code or Codex subscription, so the owner can switch between them by the week's usage.
https://github.com/open-pencil/open-pencil. Reviewed 2026-12-29 at version 0.19.0, from its source, docs, a
hands-on run of the command line, and the owner's first design in the app.

Don't confuse it with `ZSeven-W/openpencil` (another project with the same name) or pen.dev (a
commercial product, formerly Pencil). The npm packages here all start with `@open-pencil/`.

**Who uses what:** the owner uses the app. Terminal agents use only the command line, only to read and export
finished files (skill `design-to-build`). They don't draw with it.

## Setup, once per computer (Node 22.12 or later)
1. The app: https://openpencil.dev/download (Windows 10+, macOS 13+, Linux).
2. In a terminal. The versions of `cli` and `mcp` must match the app's:
```
npm install -g @open-pencil/cli@0.19.0 @open-pencil/mcp@0.19.0
npm install -g @agentclientprotocol/codex-acp @agentclientprotocol/claude-agent-acp
```
3. In the app, **Settings → Models → Run guided setup**: choose Codex, sign in, then the same for Claude Code. Both can
   stay set up. The menu beside the send button changes the model.
4. **Settings → Prompts → Design agent**: paste the block from `templates/CANVAS_RULES.md`. Leave "Replace
   OpenPencil's" off. The app sends it to Codex and Claude alike, at the start of each new chat. This matters:
   agents in the app work in the app's own folder and never see a project's AGENTS.md.
5. **Settings → Privacy**: turn off the daily ping (on by default, anonymous) and usage stats. No account is needed.

**"Update needed" or "tools not reachable":** the MCP server's version doesn't match the app's, or the app can't
start it. Run the first install command again with the app's version, then **Check again**, then restart
the app. `openpencil-mcp-http --version` in a terminal should print that version.

## Designing (the owner)
1. New file or a copy of an old one. Start a new chat, attach 2–3 images you like and one to avoid **last**, and paste
   the first prompt from the chat (`templates/CHAT_START.md`).
2. Ask for one change at a time. Move, resize and retype things by hand whenever that's faster.
3. Want to compare agents or ideas? Same prompt and images, second frame.
4. When you like the desktop version, do the phone version as a second frame, 390 wide.
5. **Finished:** select only the finished frames → **File → Export Selection** → save as
   `docs/design/source/<screen>-v1.fig` in the project. Selecting matters: a file that also holds the old designs
   mixes their colors and fonts into everything read from it.
6. In the terminal, tell the coding agent: "The design is finished. Use design-to-build."

Keep "ask before editing" modes on, and don't add other MCP servers to the app without the MCP policy.

## Reading a finished file (terminal agents; the app can be closed)
```
openpencil tree docs/design/source/home-v1.fig --depth 1
openpencil export docs/design/source/home-v1.fig --node <id> -f png -s 1 -o docs/design/reference/home-v1.png
openpencil export docs/design/source/home-v1.fig --node <id> -f jsx -o <temp folder>/home-v1.jsx
openpencil fonts docs/design/source/home-v1.fig
openpencil analyze colors docs/design/source/home-v1.fig
openpencil lint docs/design/source/home-v1.fig --preset accessibility
```
- `tree` lists each frame with its id. **Always pass `--node <id>`:** without it a PNG shows every frame in the file
  side by side, and `jsx` and `html` stop with "Nothing to export".
- `jsx` is the exact record: position, size, color, font, weight, line height, gap and text of every layer.
  It's for reading, not for the app's code (D-21), so keep it out of the repo.
- `lint` exits 1 when it finds errors. It checks contrast, 44 px touch targets, text size, spacing and
  naming. Android needs 48 dp (D-9), which it doesn't check.
- A font that isn't installed is downloaded from Google Fonts or Fontsource. If that's blocked, the export
  quietly uses another font: compare the PNG with what the owner sees in the app.
- "Only a spec exports as DESIGN.md": the `design-md` and `md` formats don't work on a normal design.

## Files
`.fig` files are binary, so git can't show what changed in them. Always commit the exported PNG beside the
source, and put the decisions in the spec. One file per screen version (D-20).

## Security notes
- The MCP server is community-maintained and has the owner's approval for the design app only. Don't add it to a
  project's `.mcp.json` or `.codex/config.toml`: terminal agents don't need it (MCP-1, MCP-2).
- Never set `OPENPENCIL_MCP_EVAL=1`; it lets an agent run any script in the editor. It is off by default.
- Open and import only your own files. `npm audit` reports a high-severity denial of service in
  `image-size` (through `pptxgenjs`, for PowerPoint export): a crafted image can hang the tool. No fix
  in 0.19.0. The risk is small on your own files; don't run it in CI on files from strangers.
- It is version 0.x and changes often. Update on purpose: app, `cli` and `mcp` together, then the versions here.

## Removing it
`npm uninstall -g @open-pencil/cli @open-pencil/mcp @agentclientprotocol/codex-acp @agentclientprotocol/claude-agent-acp`,
then uninstall the app. The PNGs and the spec stay, which is why D-20 requires them.
