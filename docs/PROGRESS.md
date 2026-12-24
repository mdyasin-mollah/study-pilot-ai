# Progress

Updated 2026-12-24.

## Phase 1 — offline foundation
- Flutter Material 3, five-tab navigation, onboarding, English/Bangla localization.
- Drift local database for subjects, notes, flashcards and planner tasks.
- CI debug APK workflow.

## Phase A — four study moods
- Exactly Light, Dark, Comfort and Glass.
- Glass uses a contrasting multi-colour backdrop, translucent white surfaces, bright glass borders, soft shadows and backdrop blur.
- Mood selection persists and transitions animate.

## Firebase integration slice
- Added the supplied Android Firebase app configuration for project `studypilot-a` and aligned generated Android applicationId/namespace to `com.studypilot.android`.
- Added Firebase Core initialization, Email/Password registration, sign-in, password reset and sign-out.
- Added Google sign-in flow; it still requires Google provider enablement and SHA-1/OAuth client registration in Firebase Console.
- Added Firestore profile upsert and per-user Firestore/Storage security rules.
- Added Firebase Storage upload helpers and Firebase Analytics SDK dependency.
- Firebase profile sync is best-effort so account creation remains successful if Firestore is not provisioned yet.

## Reliability and reminders
- Removed AnimatedSwitcher around StatefulNavigationShell to preserve nested navigator lifecycle.
- Note form now validates required fields, reports actual SQLite errors and confirms successful local save.
- Added opt-in Android daily study motivation notification and test notification control. Notifications are not scheduled without user consent.

## Still requires Firebase Console owner action
- Enable Email/Password and Google sign-in providers.
- Create the Cloud Firestore database.
- Confirm Cloud Storage is enabled and deploy firestore.rules and storage.rules.
- Add the generated debug/release SHA-1 fingerprints and configure Google OAuth client.
- Verify API key restrictions and App Check before public release.

## Remaining product work
- Full local subject/note/flashcard sync and conflict resolution.
- PDF import, page-wise extraction, reader and bookmarks.
- Persistent focus timer and analytics/streaks.
- Encrypted backup/restore.
- AI backend with explicit consent, quotas and source-grounded answers.
- Bundled Noto Sans Bengali, accessibility and signed production release.

No cloud service is described as operational until Firebase Console provisioning and device-side verification are complete.
