# StudyPilot AI Design System

## Four study moods

The old eight-colour palette system is removed. The app has exactly four persistent moods:

1. **Light** — bright, high-contrast surfaces and restrained indigo accents.
2. **Dark** — OLED-friendly near-black background, elevated charcoal surfaces and soft cool accents.
3. **Comfort** — warm paper/sepia surfaces and muted brown accents for long reading sessions.
4. **Glass** — deep atmospheric gradient, translucent surfaces, fine glass-like borders and cool luminous accents.

All moods share Material 3 components, consistent 22 px card radius, 16 px control radius, 4/8/12/16/24/32 spacing rhythm and accessible touch targets. Theme changes animate over 420 ms. Mood selection is stored in SharedPreferences.

## Migration

Existing users with a dark appearance preference are migrated to Dark; existing light/system users default to Light. The former palette preference is intentionally ignored because the eight-palette system has been retired. Language, daily goal, onboarding state and all Drift records are preserved.

## Typography

English and Bangla ARB resources are maintained separately. Bundled Noto Sans Bengali font assets and physical-device font verification remain a follow-up item; until then Android's Bengali fallback font is used.
