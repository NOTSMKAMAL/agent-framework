---
name: design-explore
description: Draw one screen in three genuinely different directions, let the owner pick, refine the pick on an editable canvas, and freeze it as the approved reference before any app code. Use for a new product, a new visual identity or a major redesign, after the design brief is approved and before the spec is written.
---

# Design explore (D-19 to D-21)

Goal: the owner chooses between pictures, which are cheap, instead of between finished builds, which
aren't. Output is an approved image and the decisions behind it. No app code.

## 1. Is this needed?
- **Full run (three directions):** new product, new visual identity, major redesign.
- **One picture, then approval:** a new screen whose layout the LOCKED spec doesn't cover. Draw it with
  the spec's tokens and components, then go to step 5.
- **Skip:** polish, fixes, and screens built from existing components in a layout the spec already has.
Say which one applies and why (R-30). There must be an approved brief (D-1); if not, run `design-brief`.

## 2. Plan the directions in words
Work on **one** screen: the reference screen from the brief (D-4). Fill this before drawing:

| | A | B | C |
|---|---|---|---|
| Idea in one sentence |  |  |  |
| Layout and what the eye hits first |  |  |  |
| Type and density |  |  |  |
| Color approach |  |  |  |
| Taken from (brief reference) |  |  |  |
| What it gives up |  |  |  |

Check the first three rows. If two directions match in layout, hierarchy and type, they are one
direction in two colors: replace one. Every direction must respect the brief's must / never list.

## 3. Draw them
- Same screen, same content, same state, same size in all three, so only the design differs. Use the
  target device's size (for example 390×844) and realistic invented data, including one long name.
- Default format, works with any agent: one self-contained HTML file per direction at
  `docs/design/explore/<screen>-a.html` (`-b`, `-c`). Fixed-size frame, inline CSS, no scripts, no
  remote files. Export each to a PNG beside it, with the `openpencil` pack or any browser's screenshot.
- If the agent has its own design tool (Claude Code's `/design`, a design MCP server), it may draw
  there instead. Export HTML or PNG into the same folder; the rest of this skill is unchanged.

## 4. Check before showing
Open every PNG and look at it. Fix, before the owner sees it: anything on the D-10 list the brief didn't
ask for, contrast and touch targets (D-9), clipped or overlapping text, a fact shown twice (D-15).
With the packs installed, run the deterministic checks too: `impeccable detect` on the HTML and
`openpencil lint --preset accessibility` on the design file. Report what they found and what you fixed.

## 5. The owner picks
Show the images together with one line each: the idea and what it gives up. Recommend one and say why.
Then stop. The owner may pick one, combine named parts ("A's layout, C's type"), or reject all three.
- **Combined:** draw the combination once and ask again.
- **All rejected:** don't draw three more. Ask what was wrong in each; the answer is missing from the
  brief. Fix the brief, then run once more (D-7).
Write the reasons for the pick and the rejections into the Taste log (D-13).

## 6. Refine on the canvas (optional)
If the owner wants to adjust by hand, turn the pick into an editable file (`openpencil` pack) at
`docs/design/source/<screen>-v1.fig`. The owner's edits win; read the file again before changing it.

## 7. Freeze it (D-20)
- Export the approved design to `docs/design/reference/<screen>-v1.png`. Later changes become `-v2`;
  an approved file is never edited or overwritten.
- Continue with `design-brief` step 3: read exact values off the approved design into the spec's
  tokens, components and screens. If the image and the spec disagree, ask; don't pick one silently.
- Delete nothing in `explore/`. The rejected directions explain the choice.

## Output
The filled direction table, the image paths, check results, the owner's pick in their words, Taste log
entries, and the frozen reference. Then the design continues in `design-brief`, not in code.
