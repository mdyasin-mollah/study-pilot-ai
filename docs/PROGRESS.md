# Progress

Updated 2026-12-24.

## Phase 1 — foundation
- Flutter Material 3 app shell, five-tab navigation, onboarding, English/Bengali localization.
- Drift SQLite storage for subjects, notes, flashcards and study tasks.
- CI validation and debug APK artifact workflow.

## Phase 2 — offline study workflows
- Local flashcards with reveal, mastered/review-again state and deletion.
- Local planner tasks with optional due dates, completion tracking and deletion.
- Focus timer UI.
- Database schema v2 migration preserves existing subject/note data.

## Phase A — four-mood design system
- Removed the eight selectable colour palettes.
- Added exactly four moods: Light, Dark, Comfort and Glass.
- Added near-black OLED Dark surfaces, warm Comfort palette and translucent gradient Glass surfaces.
- Persisted mood selection with migration from the former light/dark preference.
- Added animated theme transitions and localized English/Bangla mood labels.
- Added theme unit tests.

## Remaining product work
- Finish applying Glass surfaces and responsive polish consistently to every screen; add bundled Noto Sans Bengali font assets and verify on physical Android devices.
- PDF/document import, page-wise extraction, reader and bookmarks.
- Lifecycle-safe persistent Pomodoro timer linked to subjects.
- Real daily/weekly and subject analytics with streak tracking.
- Encrypted JSON backup/restore and integrity validation.
- Firebase Auth, Firestore sync and optional Storage backup with security rules.
- Secure callable/HTTPS AI backend, explicit consent, quotas and source-grounded answers.
- Accessibility audit, signed release build and Play Store preparation.

No AI responses, cloud sync or authentication are represented as live until configured and tested.
