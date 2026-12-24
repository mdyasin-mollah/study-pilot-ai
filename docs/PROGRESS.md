# Progress

Updated 2026-12-24.

## Phase 1 — foundation
- Flutter Material 3 app shell, five-tab navigation, onboarding, English/Bengali localization.
- Drift SQLite storage for subjects and notes, local settings, dashboard, CI validation and debug APK artifact.
- Phase 1 foundation merged into main.

## Phase 2 — premium experience and offline study workflows
- Reworked visual system with eight selectable colour palettes: Ocean, Aurora, Sunset, Mint, Rose, Midnight, Lavender and Citrus.
- Added persistent palette selection and Auto/Light/Dark appearance modes.
- Redesigned onboarding, dashboard, library, profile/settings and bottom navigation with gradients, softer surfaces, rounded geometry and subtle transitions.
- Added local Drift flashcards with flip-to-reveal, mastered/review-again state and deletion.
- Added local planner tasks with optional due dates, completion tracking and deletion.
- Upgraded database schema to v2 with an upgrade migration preserving existing subject/note data.
- Added persistence tests for flashcards and planner tasks.

## Remaining product work
- Document/PDF import, OCR and source reader/bookmarks.
- Focus timer with lifecycle-safe session persistence and real study analytics.
- Secure cloud sync/auth and backend AI tutor with citations, usage limits and consent controls.
- Generated notes, MCQ quizzes, mock exams, export/backup/restore.
- Accessibility audit, Android device verification, signed release build and Play Store preparation.

No cloud AI or sync is advertised as available without backend credentials and security review. CI must pass before this branch is merged.
