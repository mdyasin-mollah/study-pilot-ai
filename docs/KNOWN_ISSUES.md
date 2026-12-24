# Known Issues

- The four-mood design system is in active rollout; Glass translucency is implemented at the theme-surface level and still needs a full screen-by-screen blur/compositing pass.
- Noto Sans Bengali is not yet bundled; physical-device fallback and line-height verification remain.
- Focus timer is not yet persisted across process death and does not yet create analytics sessions.
- PDF/OCR, encrypted backup/restore, Firebase authentication/sync and AI backend are not implemented yet.
- The uploaded Firebase Android configuration targets package name com.studypilot.android. The current CI-generated Android project uses a different application ID; align the generated Android namespace/application ID and MainActivity package before enabling Google Services. Do not enable the plugin until that identity match is verified.
