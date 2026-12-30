---
name: design-review
description: Review built UI against the design spec, the references and the anti-slop rules, with screenshots and a scored findings list, then sort fixes into polish versus design change. Use after any UI change, before asking the owner to approve a screen, and for a design pass over an existing app.
---

# Design review (D-5 to D-22)

Two modes. **Spec mode** (D-18) reviews the written spec for screens not built yet: run section 3
items 3–8 and 10–11 against the text, and the D-16 walkthrough, then report. **Build mode** reviews
built screens: everything below.

Run this as a **fresh reviewer**, not the agent that built the screen (D-6). Read-only: report
findings; fixes go back to the builder (M-7).

## 1. Gather
- The spec (tokens, components, screens, Not in the picture, Do's and Don'ts, Taste log) and the theme file.
- The approved image of each screen (spec, Approved designs table; D-20), the references named in the
  spec or brief, and the screens being reviewed.
- **Screenshots** of every reviewed screen in its states. Take them yourself if you can run the app
  (simulator, device, or web preview, labeled as such); otherwise ask the owner for them and review
  the code meanwhile. Note which findings could only be checked on a device (R-41).
- Capture at the approved image's screen size, theme, state and data. A different size makes every
  comparison wrong (D-22).

## 2. Deterministic checks first
- Raw values in screens: `bash .agents/framework/scripts/check-design-tokens.sh <theme-file> <ui-dirs...>`.
- Theme file versus spec tokens: every value matches exactly (M-17).
- Contrast of every text/background pair used, computed from the tokens (D-9).
- Touch-target sizes from the styles (44 pt iOS, 48 dp Android).
- Approved image versus built screen, one page per screen (D-22):
  `bash .agents/framework/scripts/compare-screens.sh docs/design/reference/<screen>-v1.png <built>.png -o docs/design/reviews/<screen>-v1.html`,
  with `--page` for a web page that scrolls. Exit 1 means the sizes don't match: recapture first. How to capture
  a web page, and how to run this on Windows, is in `design-to-build` step 5.
- Web only, with the `impeccable` pack: run its detector on the page. It can't read React Native; an
  empty result there means nothing.

## 3. Review each screen against
1. **Reference match:** layout, hierarchy, density and mood versus the approved image, using the
   comparison page. List every difference, not "looks close" and not a percentage (D-22).
2. **Spec match:** only spec tokens and components; nothing invented (M-17).
3. **Platform conventions** (D-3): navigation, sheets, safe areas, gestures, Dynamic Type, haptics.
4. **Hierarchy:** one primary action that wins; spacing from the scale; alignment; type scale.
5. **States** (D-8): loading, empty, error, offline, partial, long text, huge numbers, max text
   size, keyboard open, smallest and largest screens.
6. **Slop list** (D-10), item by item.
7. **Copy** (D-11) and **motion** (D-12).
8. **Taste log** (D-13): every past correction still holds.
9. **Accessibility** (D-9); for depth, also run the `accessibility-auditor` role.
10. **Say it once** (D-15): any fact shown twice, any two controls doing one job.
11. **Real-data walkthrough** (D-16): write what each screen shows for the edge data list, including
    dates outside the current year and quantity 1. **Action placement** (D-17).

## 4. Score and report
Score 0–3 per area (0 broken, 1 weak, 2 good, 3 matches the reference). The score is input for the
owner, never approval (D-6). Then list findings, most damaging first, each with:
- screen and state, file:line, what's wrong, which rule or reference it breaks
- the smallest fix, labeled **Polish** (uses existing tokens and components; the coder may do it) or
  **Design change** (needs a spec update and the owner's approval first) per D-14

End with: what was checked on screenshots versus code only, the manual checks for the owner, and any
correction that should go into the Taste log.

If a screen fails the same area for the second time, don't propose a third pixel round: name the gap
in the brief or spec that keeps causing it (D-7).
