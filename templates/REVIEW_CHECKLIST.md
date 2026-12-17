# Review Checklist

Run against the diff, line by line. Answer each — "looks good" is not a review.

## Scope
- [ ] Every line traceable to an acceptance criterion
- [ ] No files outside declared scope
- [ ] No drive-by reformatting, renaming, or "improvements" to untouched code
- [ ] One concern only (feature OR refactor, not both)

## Structure
- [ ] Behavior lives in the module that owns the responsibility
- [ ] No logic duplicated from elsewhere in the repo
- [ ] No new coupling between modules that did not know about each other
- [ ] No new `if`/`switch` branch in central logic to support a variant (extend instead)
- [ ] Public interface unchanged, or the change is justified in the report
- [ ] No layer tunneling (UI→DB, logic→transport format)
- [ ] The analogous next requirement will not require editing this core logic again

## Correctness
- [ ] Failing-first test existed for any bug fix
- [ ] Normal, boundary, invalid, empty, duplicate, and "must not happen" cases covered
- [ ] Invariants named, and demonstrated by a test
- [ ] Error paths, empty input, and concurrent access considered
- [ ] Full/affected suite run before and after; counts reported
- [ ] Tests assert observable behavior, not internals
- [ ] No test weakened, skipped, or deleted to get green

## Quality
- [ ] Names reveal intent; no magic numbers
- [ ] Functions do one job; nesting and parameter counts reasonable
- [ ] Errors fail loudly with actionable messages; nothing swallowed
- [ ] Comments explain why, not what
- [ ] Public functions documented

## Security
- [ ] No hardcoded secrets, keys, or credentials
- [ ] Secure randomness where security-relevant
- [ ] No string-built SQL / shell / HTML from untrusted input
- [ ] Input validated at the boundary
- [ ] Dependency verified to exist and be maintained

## Hygiene
- [ ] Linter and type checker clean, nothing suppressed
- [ ] No debug prints, commented-out code, or scratch files
- [ ] README/docs updated where this made them wrong
- [ ] Report states what was verified, what was not, and debt created
