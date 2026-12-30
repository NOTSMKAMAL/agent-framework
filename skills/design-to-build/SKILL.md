---
name: design-to-build
description: Take a design the owner finished in the design app, save it as the approved reference, read its exact values into the design spec, settle what a picture can't show, then build it. Use when the owner says a design is finished, hands over a .fig file, or asks to build or code a design.
---

# From finished design to code (D-2, D-20 to D-22)

The design is already decided. Your job is to build **that** design, not to improve it or draw another one.
Never edit the owner's design file.

## 1. Check what you were given
- An approved brief: `docs/design/DESIGN_BRIEF.md`. If the design and the brief disagree (dark against light, a
  photo the brief bans), the newer decision is usually the design. List it for step 4; don't pick silently.
- The design file: `docs/design/source/<screen>-v1.fig`. If it's missing, tell the owner to select the finished
  frame in OpenPencil and use **File → Export Selection**, saving it there. Then stop.
- If the file holds more than one design, ask which frame is the finished one.
- Which sizes exist: for a website, desktop and phone; for an app, the target phone.

**Smaller work:** polish, fixes, and screens made from components and layouts the LOCKED spec already has need
no new design. Skip to step 5.

## 2. Freeze it (D-20)
Export each finished frame to `docs/design/reference/<screen>-v1.png` (`-v1-390.png` for phone). Commands are in
`.agents/framework/packs/openpencil/PACK.md`. No command line? Ask the owner to export the PNG from the app.
Open every PNG and look at it. A later change is `-v2`; an approved file is never overwritten.

## 3. Read the values; don't guess them
Export the frame as JSX and read colors, sizes, weights, line heights, spacing and text from it. Fill
`docs/design/DESIGN_SPEC.md` from `templates/DESIGN_SPEC.md`:
- Tokens: round values the tool left uneven (`119.99%` is `1.2`). If five near-identical grays exist, propose one.
- **Fonts:** list them. Each must be one the product may ship (Google Fonts, or a license in the repo). A font
  that is only on the owner's computer looks different to everyone else.
- Compute contrast for each pair in use (D-9). Run the accessibility lint.
- Compare every name, number, date and link with the brief's content. A changed fact is a finding.

## 4. Settle what the picture can't show, then stop once
Walk the design with real and edge data (D-16), run `design-review` in spec mode (D-18), and fill the spec's
"Not in the picture" table: other screen sizes · what stays fixed or scrolls · hover, focus and pressed · where each link goes ·
loading, empty, error, long text · images that are still a placeholder box. Put **your proposed answer** beside
each, so the owner can say "yes to all".

No phone design for a website? Offer both: the owner designs it in the app, or you propose the order in words
and they approve the built phone screen.

**One stop for everything:** show the frozen picture, the spec, that table, and the build plan (files,
dependencies, tests). If the build is Risky, this is also Gate 1. Wait for the owner's yes.

## 5. Build
- The reference screen first (D-4). Tokens go into the theme file; screens use only tokens.
- Rebuild it in the project's own components, with tests (D-21). Exported JSX or HTML is for reading values, never
  for pasting: it fixes every position for one screen size.
- Capture the built screen at the design's width, and compare (D-22):
```
npx --yes playwright@1.66.1 screenshot --channel chrome "--viewport-size=1440,900" --full-page http://localhost:3000 docs/design/reviews/<screen>-1440.png
bash .agents/framework/scripts/compare-screens.sh docs/design/reference/<screen>-v1.png docs/design/reviews/<screen>-1440.png --page -o docs/design/reviews/<screen>-v1.html
```
  This uses the Chrome already installed. Leave out `--page` for a phone app screen. In PowerShell, run scripts
  with Git Bash: `& "$env:ProgramFiles\Git\bin\bash.exe" <script> ...`. Plain `bash` there can open WSL instead.
- Fix every difference you can as polish. List the rest.
- For a website, also look at 390 wide and one width between phone and desktop: nothing overlaps or scrolls
  sideways.

## 6. Hand over for review
Give the owner the comparison page. A different agent runs `design-review` (D-6). When the owner approves the
screen, mark the spec **LOCKED**, then build the remaining screens.

## Output
Frozen pictures, the filled spec, the owner's answers, the built reference screen with its comparison page, what
was checked and what wasn't (R-41), and the git commands.
