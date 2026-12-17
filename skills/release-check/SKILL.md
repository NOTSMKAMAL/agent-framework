---
name: release-check
description: Check that a project is safe to release (app store submission, production deploy, public launch), covering CI, secrets, data rules, deletion, privacy, error monitoring and rollback. Use before any release; the owner performs the release itself.
---

# Release check

The agent checks and reports; the owner releases (SEC-13). Every item is pass, fail or not
applicable, with evidence. One fail means "not ready".

## Code and pipeline
- [ ] Default branch CI green: tests, lint, types, secret scan, dependency audit (SEC-17).
- [ ] No open security-review findings on merged branches (SEC-14).
- [ ] Debug logging off or removed in the release build (SEC-8); no dev-only endpoints, proxies or
      test keys in release config.
- [ ] Version number and changelog updated.

## Secrets and access
- [ ] Every secret that ever appeared in git history, logs or chat has been rotated (SEC-4).
- [ ] Production secrets live only in the secret manager; client bundles contain only client-safe keys (SEC-1).
- [ ] Data-access rules deployed match the reviewed, tested rules (SEC-6).
- [ ] Billing alerts or budgets set on any paid cloud service.

## Users and data
- [ ] Account deletion verified end to end on a disposable account: identity, data, caches,
      scheduled jobs, third-party tokens (SEC-11).
- [ ] A public privacy-policy URL exists and matches what the app collects (SEC-10).
- [ ] Third-party attribution and license requirements are met.

## Operations
- [ ] Error monitoring or crash reporting is on (the Sentry pack, or the platform's own).
- [ ] Rollback plan written: how to revert or hotfix, and who does it.
- [ ] Release-candidate build tested on a real device or staging environment, with the manual
      checks listed (R-41).

## Report
The checklist with evidence, a ready / not-ready verdict, and the owner's to-do list for anything
only the owner can do (store accounts, console settings, billing).
