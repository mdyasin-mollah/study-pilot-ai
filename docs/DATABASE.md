# Database

Drift schema v1:
- subjects: UUID text ID, name, color, archived flag, created and updated timestamps.
- study_notes: UUID text ID, title, content, optional subject ID, created and updated timestamps.

SQLite is local and reactive streams update the UI. Subject archive hides it from active subjects. Subject deletion sets any linked note subject reference to null. Schema changes must increment schemaVersion, include migration logic and tests.

Planned cloud entities include profiles/preferences, subjects/chapters, documents/pages/chunks, notes, conversations/messages/sources, decks/cards/reviews, quizzes/questions/attempts, exams, plans/tasks/sessions, reminders, usage and sync operations. Use UUID ownership, foreign keys, indexes and RLS. Store document bytes in private object storage.
