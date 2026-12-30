---
name: design-brief
description: Turn what the owner wants into an approved design brief and a locked spec before any UI is built, so the design lands in a few rounds instead of many. Use before designing a new app, a new screen or flow, or a redesign, and whenever the owner says a design "isn't it" without saying why.
---

# Design brief (D-1, D-2, D-3)

Two stops for the owner: the **brief** (end of step 2) and the **spec** (step 5). Between them,
`design-explore` turns the brief into an approved picture.

Goal: capture the owner's taste as checkable decisions **before** anything is drawn. Every question
answered here is a round of redesign that won't happen later.

## 1. Read what exists
Read the Project section of AGENTS.md, the current design spec if any (and its Taste log), the theme
file, and any references in the design folder (for example `docs/design/reference/`). Don't ask the
owner for anything these already answer.

## 2. Interview the owner (one short batch, multiple choice where possible)
Fill `templates/DESIGN_BRIEF.md`. Required:
- **Product and user:** who opens this, where, how often, and the one job they came to do.
- **Platform:** iOS, Android, web, or adaptive. This sets the conventions (D-3).
- **3 references** (apps or screens the owner likes) and, for each, **what exactly to take**
  ("the density of Things 3's lists", not "Things 3").
- **2 anti-references** and what to avoid in each.
- **3 mood words** and one word it must never feel like.
- **Primary action per screen.** One. If the owner names two, ask which wins.
- **Must / never list:** for example "must show expiry at a glance", "never use cards for list rows".
- **Hard constraints:** existing brand colors or fonts, dark or light, accessibility needs, motion level.

If the owner can't answer one, offer 2–3 concrete options with a screenshot or short description and
let them pick. Don't fill a gap with a default (that's where slop comes from, D-10).

**Stop: the owner approves the brief.** Then, for a new product, a new visual identity or a major
redesign, run `design-explore` (D-19) and come back to step 3 with the approved image. For anything
smaller, that skill's step 1 says whether a picture is needed.

## 3. Turn the brief into the spec
Write or update the design spec (template `templates/DESIGN_SPEC.md`):
- Read values off the approved image and its source file, not from memory. The image goes in
  the spec's Approved designs table (D-20).
- Tokens with exact values. Check contrast pairs (D-9) by computing them, and say the ratios.
- Components every screen is built from, with their states.
- Per screen: layout, primary action, every state (D-8), copy (D-11), motion (D-12).
- Do's and Don'ts from the must / never list and the anti-references, plus the D-10 bans that apply.
- Choose the **reference screen** (D-4): the one that exercises the most components.

## 4. Walk it (D-16) and review it (D-18)
Write the edge-data walkthrough for every screen and run `design-review` in spec mode. Fix the spec
until each screen says each fact once, has one control per job, and reads clearly with real data.

## 5. Gate
Stop for the owner's approval of the spec. Status stays DRAFT until the reference screen
is approved on screen (D-4, D-5); then the owner marks it LOCKED.

## Output
The filled brief, the spec diff, the computed contrast table, the chosen reference screen, and the
questions still open. No code.
