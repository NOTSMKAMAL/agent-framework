# Provenance — where each part of the framework comes from

Every rule traces to CS 180 course material or the supplementary reading. Useful when
defending the framework in class, and when deciding whether a rule still applies in a new
context.

| Framework element | Source |
|---|---|
| Prime Directive; understand → bound → specify → verify | Lec 9, "The Bottleneck Shift": generation is cheap, specification and verification are expensive |
| Three jobs of code (behavior, future change, communication) | Lec 8, "Three jobs of code" |
| "Functionally right, structurally wrong" | Lec 5 & 10, NITR — patch passes tests but violates module boundaries |
| "Locally right, globally poisonous" | Lec 10, EvoClaw milestone DAG — a shortcut in M1 poisons M4 |
| 90–93% of defects are code smells; tests ≠ clean code | Lec 16 (linting), Sonar / arXiv:2508.14727 (2025) |
| R-1..R-5 (understand before action) | Lec 2 principles: rigor and formality; Lec 9, "many AI failures are unasked requirements" |
| R-6..R-9 (scope discipline) | Lec 8, two hats; Lec 9, "bounded, reviewable change" |
| R-10, R-12 (hallucinated deps, no fabrication) | Lec 16 (linting), hallucinated dependencies as an LLM failure class |
| R-14 (delete nothing you don't understand) | *SE at Google* Ch. 1, Hyrum's Law |
| R-15 (no suppression) | Lec 16 (linting): agents add `eslint-disable` to pass checks; block it |
| R-16..R-20 (structure) | Lec 5 & 6, SOLID; Lec 2 & 7, cohesion/coupling/information hiding; Lec 6, NITR 013 (keep behavior change local) |
| R-17 specifically | Lec 6, NITR 014 — add markdown export by extension, not by another `else if` |
| R-21..R-25 (verification) | Lec 12, testing levels and "test often, test early"; Lec 9, weak vs strong harness (1/6 vs 6/6 scenarios) |
| R-29 (stop after 3 attempts) | Lec 10, trajectory analysis — loop and drift as observable failure modes |
| Workflow loop (brief → retrieve → plan → edit → validate → recover → escalate) | Lec 10, "From Scores to Trajectories"; Lec 9, ReAct / CodeAct / self-reflection |
| Context packet | Lec 3 & 9, context engineering — "disciplined selection, not dumping the whole repo" |
| §6 Code Quality | Lec 2 principles; Lec 8 code smells |
| §6 Security defaults | Lec 16 (linting): CWE-330 weak randomness, CWE-798 secrets, CWE-89/94 injection, OWASP LLM Top 10 excessive agency; Fu et al., ACM TOSEM 2024 |
| §7 Testing | Lec 12 (levels, black/white box, statement & branch coverage, infinite input space), Lec 13 (regression test selection) |
| §8 Architecture | Lec 4 & 5 (architecture vs design, pipe-filter, layered, client-server, MVC); Lec 6 (4-step system breakdown); project README (brain / brawn / skin) |
| §9 Debugging | Lec 14 — fault localization, delta debugging (subsets, complements, granularity, reduce, 1-minimality) |
| §10 Documentation | Lec 15, code review as a forcing function for documentation; Lec 9, context resets need repository memory |
| §11 Git & Changes | Lec 15, code review practice at Google/Yelp/Facebook; Lec 8, "keep changes small, do code reviews" |
| §12 Structural oracles | Lec 10, "Functional Tests vs Structural Oracles" and the five maintainability dimensions |
| Dual lint config (stricter for generated code) | Lec 16 (linting), Haponenka 2025 dual-config pattern |
| Generator → lint gate → evaluator | Lec 16 (linting), Anthropic harness-design architecture |
| S-9 scaling arithmetic (400 vs 90,000) | Lec 8 & 11, Instagram follow-recommendation scaling example |
| "Measure first, then optimize" | Lec 8, "Ask and calculate before design" |

## Design rules (core/DESIGN.md), added in v0.2.0
| Rule(s) | Source (adapted in our own words; licenses permit reuse with attribution) |
|---|---|
| D-3 platform modes, D-10 anti-pattern catalog, D-14 polish idea | Impeccable, Paul Bakaus — https://github.com/pbakaus/impeccable (Apache-2.0) |
| D-4 to D-7 reference → stills → fresh critic → owner approval loop | cook, Leon Lin — https://github.com/Leonxlnx/cook (MIT) |
| D-13 corrections become written rules; D-12 motion review | Emil Kowalski's skills (`learn-taste`, `review-animations`) — https://github.com/emilkowalski/skills (MIT) |
| Spec section order and token-first spec | Google Labs DESIGN.md format — https://github.com/google-labs-code/design.md (Apache-2.0, alpha) |
| D-3, D-8, D-9 | Apple Human Interface Guidelines; Material 3; WCAG 2.2 |
| D-10 additions in v0.4.0 (cream backgrounds, italic serif headlines, nested cards, eyebrow labels, replacement fonts) | Impeccable 4.13.22 detector catalog (`detect --list-rules`), read 2026-12-29 |
| D-20 to D-22 | Owner-supplied design-tool research (2026-12-29), cut down to what v0.3.0 lacked, then tested by hand |
| D-19 (2.0.0), chat → design app → terminal | The owner's own workflow, set after the first real project (2026-12-29) |

## Reading list
- CS 180 Lec 1–16 (UC Riverside, Qian Zhang)
- *Software Engineering at Google*, Ch. 1 — time, scale, trade-offs; Hyrum's Law
- NITR (Needle in the Repo) — https://github.com/ucr-riple/NITR
- Agile Manifesto — https://agilemanifesto.org
- Sonar / arXiv:2508.14727 (2025) — quality and security of AI-generated code
- Fu et al., ACM TOSEM 2024 — security weaknesses of Copilot-generated code
