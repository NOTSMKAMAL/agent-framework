---
name: design-brief
description: Turn what the owner wants into an approved design brief before anything is drawn. Use before designing a new app, a new screen or flow, or a redesign, when a project has no brief, and whenever the owner says a design "isn't it" without saying why.
---

# Design brief (D-1)

Goal: capture the owner's taste as checkable decisions **before** anything is drawn. Every question
answered here is a round of redesign that won't happen later. Words only: no drawings, HTML or code.

## Where this happens
Normally in a chat app, not the terminal: the owner gives `templates/CHAT_START.md` to any AI, answers its
questions and saves the results in the repo. If you are in a terminal and there is no brief, say so and
point the owner to that file. Interview them here only if they want that.

## 1. Read what exists
`docs/PROJECT_BRIEF.md`, `docs/design/DESIGN_BRIEF.md`, the Project section of AGENTS.md, the design spec and
its Taste log. Don't ask the owner for anything these already answer. If an approved brief exists, use it.

## 2. Interview the owner
Use the questions in `templates/CHAT_START.md` (that file is the only list) and fill
`templates/DESIGN_BRIEF.md`. The three that matter most:
- **What exactly to take** from each thing they like ("the density of Things 3's lists", not "Things 3"), and
  what to avoid. Words are enough; the images go into the design app later.
- **One primary action per screen.** If the owner names two, ask which wins.
- **The real content.** A layout built on invented text breaks when the real text arrives.

If the owner can't answer one, offer 2–3 concrete options and let them pick. Don't fill a gap with a default
silently (that's where slop comes from, D-10).

## 3. When a design "isn't it"
Don't redraw. Ask what is wrong, turn the answer into a rule in the Taste log (D-13), and fix the brief.

## Output
The filled brief, the first prompt for the design app, and the questions still open.
**Stop: the owner approves the brief.** Next the owner designs in the design app (D-19). When they say it's
finished, `design-to-build` takes over.
