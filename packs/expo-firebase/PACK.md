# Pack: expo-firebase

For React Native apps built with Expo, using Firebase Auth, Firestore and Cloud Functions. Copy the
relevant parts into the Project section; the rules below apply whenever this pack is installed.

## Default commands (confirm against package.json)
- Install: `npm ci` (and `npm ci` in `functions/`)
- Run: `npx expo start` (`--clear` after dependency or config changes)
- Test: `npm test` · Lint: `npm run lint` · Types: `npx tsc --noEmit` (or `npm run typecheck`)
- Bundle check: start Expo and request the iOS bundle; it must return HTTP 200
- Functions deploy: owner only (SEC-13)

## Environment
- Node: the LTS line the installed Expo SDK supports, pinned in `.node-version`. Odd-numbered Node
  releases are not LTS; don't use them.
- Never `npm install` to fix a missing module; reinstall from the lockfile first (M-13).

## Secrets and config (SEC-1)
- `EXPO_PUBLIC_*` variables and `app.config` `extra` are **public**: they ship inside the app bundle.
  Only provider-documented client-safe values go there (the Firebase web config is one).
- Third-party API secrets (nutrition APIs, AI providers, payment secret keys) live only in Cloud
  Secret Manager and are used only from Cloud Functions.
- Emulator secret files (`functions/.secret.local`, `functions/.env.local`) must be git-ignored
  before they're created (SEC-3).

## Architecture defaults
- Screens (`app/`) present; they don't sign requests, hold secrets or talk to third-party APIs directly.
- A client API module calls Cloud Functions with the user's Firebase ID token.
- Cloud Functions verify the ID token first and use its uid (SEC-5), hold credentials, and never
  return upstream error bodies to the client (SEC-9).
- Every LLM call goes through one Cloud Function gateway that verifies the user and enforces
  per-user quotas; prompts and model choice stay server-side.

## Sensitive paths to list in the Project section (SEC-14)
`firestore.rules`, `database.rules.json`, `storage.rules`, `functions/`, `FirebaseConfig.*`,
`app.config.*`, `eas.json`, auth screens and providers, account deletion, payments and entitlements,
`.gitignore`, `.github/workflows/`.

## Data rules (SEC-6)
- Owner-scoped: `request.auth.uid == userId`. Never `if true`.
- Every rules change ships alone, with emulator tests for anonymous, other-user and owner access.

## Account deletion (SEC-11)
Deleting an account removes the Firebase Auth user and everything under `users/{uid}` (a recursive
delete in a Cloud Function), clears local caches and scheduled notifications, and revokes Sign in
with Apple tokens. Apple requires in-app account deletion for apps that offer account creation.
Cloud Functions need the Blaze plan: set a budget alert.

## Release (skill `release-check`, plus)
- Remove dev-only proxy URLs and debug flags from release config.
- Test sign-in with every provider, scanning, notifications and deletion on a signed device build,
  then again in TestFlight.
- A public privacy-policy URL is required in the app and in App Store Connect.
