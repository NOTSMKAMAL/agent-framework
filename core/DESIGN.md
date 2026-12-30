# Design rules (D-1 to D-22)

Why these exist: redesign churn is the most expensive failure in AI-built apps. An agent asked for
"a modern design" fills every gap with the same defaults every other agent uses (the "AI slop" look),
the owner rejects it, and the loop repeats at full price. These rules move the decisions to the start,
show real screens early, and turn every correction into a written rule so it never has to be made
twice. They apply to every agent that designs or builds UI, and to the owner's reviews.

Sources (adapted, not copied): Impeccable (Apache-2.0, pbakaus/impeccable) for the anti-pattern
catalog and platform modes; cook (MIT, Leonxlnx/cook) for the reference → stills → fresh critic →
owner approval loop; Emil Kowalski's skills (MIT) for turning corrections into rules ("learn-taste")
and animation review; Google's DESIGN.md format (Apache-2.0) for the spec's section order; Apple
Human Interface Guidelines, Material 3 and WCAG 2.2 for platform and accessibility floors.

**The order for new design work, in three places:**
1. **Chat app:** questions and answers in words, ending in an approved brief (D-1, `templates/CHAT_START.md`).
2. **Design app:** the owner designs with an agent, using reference images and hand edits, until the owner
   says it's finished (D-19, `templates/CANVAS_RULES.md`).
3. **Terminal:** the coding agent freezes the finished design in the repo (D-20), reads its values into the
   spec (D-2, D-18) and stops once for approval. Then it builds the reference screen (D-4) and compares it with
   the design (D-22). The owner approves → spec LOCKED → the remaining screens. Skill: `design-to-build`.

## Decide before drawing
- **D-1 No pixels before an approved design brief.** Before any visual work, the owner approves a
  brief (skill `design-brief`, template `templates/DESIGN_BRIEF.md`): product and user, platform,
  **2–3 references with what to take from each**, **1–2 anti-references with what to avoid**, 3 mood words,
  the one primary action per screen, a must / never list, and the real text. Words are enough; the images
  are attached later, in the design app. "Make it modern" is not a brief.
- **D-2 The spec is the single source of truth.** The design spec (template `DESIGN_SPEC.md`) holds
  the tokens (color, type, spacing, radius, elevation, motion) as exact values, plus components,
  screens and states. Tokens are normative; prose explains them. Code reads tokens from one theme
  file. Screens never contain raw colors, font sizes or spacing values (check:
  `.agents/framework/scripts/check-design-tokens.sh`).
- **D-3 Platform conventions are the default.** iOS apps follow the Apple Human Interface Guidelines
  (navigation, sheets, safe areas, system gestures, Dynamic Type, haptics); Android follows Material 3.
  Breaking a convention is a spec decision with a reason, never an accident. No iOS app in Android
  clothing, or the reverse.

## Show, then approve
- **D-4 Reference screen first.** Build one representative screen completely (all states) and get
  the owner's approval before building the rest. The rest then copies its decisions.
- **D-5 Every build round ends with screenshots next to the reference.** A build round is: build →
  capture the screens (simulator, device, or web preview labeled as such) → put them side by side
  with the reference → review (D-6) → owner decides. Describing a screen is not showing it (R-11).
- **D-6 The author never grades its own design.** Review comes from a fresh reviewer (skill
  `design-review`, role `design-reviewer`) that did not build it, and approval only from the owner.
  An agent's own "this matches the reference" is not evidence.
- **D-7 Two build rounds, then stop.** This is about built screens; the owner may take as many rounds as
  they like in the design app. If a built screen still misses after two rounds, stop iterating on pixels.
  Find what the brief or spec failed to say, fix the spec (owner approves), then build again. A third
  blind round is the churn these rules exist to prevent (compare R-29).

## Quality floor
- **D-8 Every state is designed.** Loading, empty, error, offline, partial data, success; the longest
  realistic text and the largest numbers; the largest accessibility text size; keyboard open; the
  smallest and largest supported screens. A screen with only its happy path is unfinished.
- **D-9 Accessibility floor.** Text contrast at least 4.5:1 (3:1 for large text and meaningful
  icons), computed from the tokens; touch targets at least 44×44 pt (iOS) or 48×48 dp (Android);
  every control labeled; meaning never carried by color alone; Reduce Motion respected.
- **D-10 No AI-slop defaults.** These are banned unless the owner or the spec explicitly chooses one. The
  owner's reference images and hand edits count as choosing; record it in the brief and move on:
  - purple, violet or indigo-to-blue gradients; gradient text; neon or "dark glow" accents; radial halos
  - a thick colored stripe on one side of a card; glassmorphism stacked on glassmorphism
  - grids of identical cards (icon in a rounded tile + heading + two lines), repeated for everything
  - the "hero metric" block (huge number, small label, gradient accent) used as decoration
  - pure `#000000` or `#FFFFFF` surfaces with no tint; gray text on colored backgrounds
  - one spacing value everywhere; everything centered; equal visual weight for every element
  - bouncy or elastic easing; animation with no purpose; motion that ignores Reduce Motion
  - emoji used as icons; mixed icon sets; a new font the spec didn't name
  - placeholder copy ("Welcome back!", "Unlock your potential", lorem ipsum), title-case everywhere
  - decorative 3D blobs, stock illustrations or mesh backgrounds the brief didn't ask for
  - the "tasteful" defaults: a warm cream or beige background, an oversized italic serif headline
  - cards inside cards; a hairline border plus a wide soft shadow on every card
  - a tiny uppercase label or pill above every heading; numbered section labels; pulsing status dots
  For a new project the brief also picks a typeface deliberately; Inter, Roboto, Arial or the system
  font "because it's the default" is a slop signal, and so are its usual replacements (Geist, Space
  Grotesk, Plus Jakarta Sans, Fraunces). A locked spec that chose one is fine.
- **D-11 Copy is design.** Buttons are verbs ("Save item", not "Submit"); errors say what happened and
  what to do next; empty states say how to fill them; sentence case.
- **D-12 Motion explains change.** Durations and curves come from the spec; every animation has a
  reason (where something came from, what changed, what to do next); Reduce Motion gets a non-moving
  alternative.

## Keep it fixed
- **D-13 Corrections become rules.** When the owner corrects a design ("too cramped", "that green is
  wrong", "never use cards here"), the agent writes the correction into the spec's **Taste log** in
  the same branch, as a rule with the date, and fixes every place it applies. The same correction is
  never needed twice.
- **D-14 Polish versus design change** (refines M-17). **Polish** uses only what the spec already has:
  aligning to the spacing scale, using an existing token or component instead of a one-off, adding a
  missing state using existing components, fixing copy, contrast or touch targets within the tokens.
  The coding agent may polish without a spec change and lists every polish item in its report.
  **Design change** is anything new: a color, size, font, icon, component, layout or interaction the
  spec doesn't have. It goes into the spec first, with the owner's approval, then into code.

## Make it make sense (added after Fridgy's Food detail review: every issue was in the spec, not the code)
- **D-15 Say it once.** Each fact appears once per screen: no number repeated beside the metric that
  already shows it, no label restating a heading. Each job has one control: no stepper beside an
  action that does the same thing, no two buttons that reach the same place.
- **D-16 Walk it with real data.** Before a spec is approved and again in every review, walk each
  screen with edge data and write down exactly what it shows: dates today, tomorrow, next year and
  last year (a date outside the current year shows its year); counts 0, 1, 2 and 4 digits; quantity
  1 (singular units); the longest realistic name; every optional field missing (no date, no
  nutrition, no brand, no photo). If the written result is confusing, the spec is wrong.
- **D-17 Actions sit where the platform puts them.** One primary action per screen, in reach.
  Destructive actions go at the end of the content or in a menu, always with a confirmation, never
  floating beside or under the primary action. Edit opens editing; a screen doesn't also edit inline
  unless the spec says why.
- **D-18 Review the spec before the code.** Every new or changed screen gets a spec review (skill
  `design-review`, spec mode: D-8, D-11, D-15 to D-17 on the written spec) and the owner settles the
  findings before the coder starts. Fixing a sentence costs less than a build round.

## Design in the design app, build from the repo
- **D-19 The owner designs in a visual editor, never through the terminal.** (Meaning changed in 2.0.0; it was
  "three directions before one build".) A new product, a new visual identity, a major redesign, or a screen the
  LOCKED spec doesn't cover is designed in the design app (pack `openpencil`), by the owner and an agent
  together: images of what they like, images of what to avoid, one change at a time, hand edits whenever
  that's faster. The owner's edits win. Terminal agents don't draw candidates, as HTML or anything else, unless
  the owner asks for that. More than one direction is optional: ask for a second frame. Polish, fixes and
  screens made from existing components and layouts need no new design.
- **D-20 The design app is a workspace; the repo is the record.** A design is approved only once the finished file
  and its exported picture are in the repo and its decisions are in the spec. The project must stay
  buildable if the design tool disappears. An approved file is never edited or overwritten; changes make a new
  version. Design tools get invented sample data or text that will be public anyway: no users' data, secrets
  or production content. Reference images are other people's work: keep them out of the repo.
- **D-21 Generated design code is a picture.** HTML, CSS or components exported from a design tool show
  what to build; they aren't pasted into the app. Rebuild from the project's components and theme tokens
  (D-2), with tests (R-21). On a native app they also say nothing about safe areas, the keyboard,
  gestures or performance: those come from D-3 and a device.
- **D-22 Compare at the same size.** Before the owner sees a built screen, put it beside the approved
  image at the same screen size, theme, state and data
  (`.agents/framework/scripts/compare-screens.sh`; `--page` for a web page that scrolls). List every visible difference and label it polish or
  design change (D-14). No match percentages: list what differs, never "close enough".
