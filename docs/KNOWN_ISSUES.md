# Known Issues

- Firebase Android configuration is now wired to the registered package com.studypilot.android. Firebase Console provider/database/bucket provisioning and rules deployment still require project-owner action.
- Google Sign-In needs the actual signing SHA-1 fingerprints and an OAuth client registered in the Firebase/Google Cloud project; the supplied google-services.json has an empty oauth_client list.
- Firestore currently writes the authenticated user's profile only. Full local study-data synchronization and conflict resolution are not yet implemented.
- Firebase Storage upload helpers exist, but a user-facing document upload flow is not yet connected.
- Daily reminders are opt-in and use Android's daily repeating notification API; precise user-selected wall-clock schedules and reboot/device testing remain.
- The Flutter framework assertion screenshot did not include the complete stack trace. Removing AnimatedSwitcher around StatefulNavigationShell addresses a concrete lifecycle risk, but device verification is still required to confirm the assertion is gone.
- The note save flow now validates input, catches database exceptions and confirms success. The exact original device-side SQLite error was not supplied, so verify note create/delete on the updated APK.
- Glass panels use BackdropFilter blur and high-contrast translucent borders on the Library and Profile screens; a final pass over every remaining page is still required.
- Noto Sans Bengali is not yet bundled.
- Focus timer is not yet persisted across process death or recorded in analytics.
- PDF/OCR, encrypted backup/restore and AI backend are not implemented.
