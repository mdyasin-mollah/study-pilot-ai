# Architecture

Flutter feature-first application. Riverpod manages state, go_router manages navigation, Drift/SQLite stores study records and SharedPreferences stores small preferences. Widgets use database providers rather than raw SQL.

Future backend boundary: Supabase Auth, PostgreSQL, private Storage and server-side Edge Functions. LLM secrets never belong in the mobile client. Cloud sync and AI are not simulated in Phase 1.

Folders: app composition under lib/app, reusable infrastructure under lib/core, features under lib/features, ARB translations under lib/l10n, backend migrations/functions under backend and technical notes under docs.

Future agents must preserve user data, add Drift migrations and tests for schema changes, keep secrets out of Git, and label unfinished features honestly.
