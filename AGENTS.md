# Working on agent-framework itself

This repository is the framework, not a project that uses it. Agents editing it follow the rules in
`core/` and `reference/CS180.md` as written, plus these:

- **Rule IDs are permanent.** Never renumber, reuse or silently delete an R, M, SEC or MCP rule.
  Retire one by marking it "(retired: reason, version)". Changing a rule's meaning is a MAJOR version bump.
- **Keep the always-read core lean.** `core/CORE.md` is loaded by every agent on every task. Detail
  goes in `core/*.md`, `reference/`, skills or packs. Measure: `wc -lc core/CORE.md` should stay
  under about 110 lines and 8,000 bytes. A new line there replaces an old one.
- **A new rule has to earn its place.** Add one only if the failure happened more than once and a script,
  a setting or an existing skill can't prevent it. Task levels are defined only in `core/CORE.md`; other
  files refer to them and never restate the list.
- **Agent-neutral wording.** Say "the agent", not a product name, except where a tool genuinely
  differs (file locations, config formats). Skills follow the Agent Skills spec: the folder name
  matches `name:` in SKILL.md, and `description` says when to use it.
- **No project specifics in core.** Project facts belong in a project's AGENTS.md; stack facts in a pack.
- **Claims about other tools need a source.** Note the source and date in `packs/README.md` for
  anything about another product's behavior, pricing or license (R-12).
- **Every change:** bump `VERSION` (semver), add a CHANGELOG entry, run
  `./install/install.sh <scratch-dir> --dry-run` and a real install into a throwaway git repo, and
  report the result.
- **Never commit** course PDFs, textbooks, or anything else you don't have the right to redistribute.
