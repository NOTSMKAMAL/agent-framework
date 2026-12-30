# <Project> Design Spec v0.1

> **Status: DRAFT.** Becomes **LOCKED** when the owner approves the reference screen on screen (D-4).
> Once locked, M-17 and D-14 apply: polish within these tokens is allowed; anything new changes this
> file first, with the owner's approval.
> Brief: `docs/design/DESIGN_BRIEF.md`. References: `docs/design/reference/`. If a reference and this
> file disagree, this file wins.
> Sections 1–8 follow the order of Google's DESIGN.md format, so the file can later be linted with
> its tools; tokens are normative, prose explains them.

## 1. Overview
Product, user, platform (D-3), mood words, the reference screen, and 3–6 principles that decide close
calls (for example "expiry is the loudest thing on every food row").

### References
| Reference | Take exactly this | File |
|---|---|---|
|  |  |  |

### Approved designs (D-20)
The picture each screen is compared with (D-22). One row per size. A change adds a new version; old rows stay.
| Screen | Size | Version | Image | Editable source | Approved on |
|---|---|---|---|---|---|
|  |  | v1 | `docs/design/reference/<screen>-v1.png` | `docs/design/source/<screen>-v1.fig` |  |

### Not in the picture
What the design doesn't show, with the answer the owner approved (skill `design-to-build`, step 4).
| Question | Answer | Approved |
|---|---|---|
| Other screen sizes, and where the layout changes |  |  |
| What stays fixed, what scrolls |  |  |
| Hover, focus, pressed |  |  |
| Where each link and button goes |  |  |
| Loading, empty, error, long text |  |  |
| Placeholder images: who supplies them |  |  |

### Anti-references
| Anti-reference | Avoid exactly this |
|---|---|
|  |  |

## 2. Colors (the theme file must match exactly)
| Token | Value | Use |
|---|---|---|
|  |  |  |

Contrast pairs actually used (computed, D-9):
| Text token | Background token | Ratio | Passes |
|---|---|---|---|
|  |  |  |  |

## 3. Typography
| Role | Family (and where it ships from) | Size / line height | Weight | Notes |
|---|---|---|---|---|
|  |  |  |  |  |
Dynamic Type behavior:

## 4. Layout
- Spacing scale (the only allowed values):
- Grid, margins, safe areas:
- Minimum touch target: 44 pt (iOS) / 48 dp (Android)

## 5. Elevation and depth
Shadows, overlays, sheets, blur (and where each is allowed):

## 6. Shapes
Radius scale and where each applies; icon set, sizes, and the single icon component:

## 7. Components
Every screen is built from these; no one-off styling. For each: purpose, variants, states (default,
pressed, disabled, loading, error), tokens used.

## 8. Do's and Don'ts
- Do:
- Don't: (include the D-10 bans that matter for this product and every anti-reference)

## 9. Screens
One subsection per screen: purpose, the one primary action, layout, components, copy (D-11), motion
(D-12), and every state (D-8): loading, empty, error, offline, partial, long text, large numbers, max
text size, keyboard open, small and large screens. Link the reference image.

## 10. Motion
Durations, curves, what animates and why, Reduce Motion alternatives.

## 11. Data the design needs
Fields or logic the screens depend on (these become briefs for the coder).

## 12. Taste log (D-13)
Every correction the owner has made, as a rule. Agents read this before any UI work.
| Date | Rule | Applies to | Came from |
|---|---|---|---|
|  |  |  |  |

## Changelog
| Date | Version | Change | Approved by |
|---|---|---|---|
|  |  |  |  |
