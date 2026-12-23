# Release

Phase 1 provides an unsigned debug APK artifact only. No signed release is claimed.

Before production: configure Supabase and review RLS/storage policies; set Android application ID and version; configure signing key and passwords only as GitHub Secrets; build signed APK/AAB; test Android 12 and current Android; verify offline persistence, Bengali fonts, backup/restore and permissions; prepare Play Console disclosures from actual data flows. Never commit signing keys or credentials.
