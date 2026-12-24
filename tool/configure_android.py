from pathlib import Path
import re
import shutil

root = Path(__file__).resolve().parents[1]
app_gradle = root / "android/app/build.gradle.kts"
text = app_gradle.read_text()
text = re.sub(r'namespace\s*=\s*"[^"]+"', 'namespace = "com.studypilot.android"', text)
text = re.sub(r'applicationId\s*=\s*"[^"]+"', 'applicationId = "com.studypilot.android"', text)
if 'id("com.google.gms.google-services")' not in text:
    text = text.replace('id("com.android.application")', 'id("com.android.application")\n    id("com.google.gms.google-services")')
if 'firebase-bom' not in text:
    text += '\n\ndependencies {\n    implementation(platform("com.google.firebase:firebase-bom:35.3.0"))\n    implementation("com.google.firebase:firebase-analytics")\n}\n'
app_gradle.write_text(text)

settings = root / "android/settings.gradle.kts"
settings_text = settings.read_text()
if 'com.google.gms.google-services' not in settings_text:
    android_plugin = re.search(
        r'(?m)^\\s*id\\("com\\.android\\.application"\\)\\s+version\\s+"[^"]+"\\s+apply false\\s*$',
        settings_text,
    )
    if not android_plugin:
        raise SystemExit("Could not find the versioned Android Gradle plugin in settings.gradle.kts")
    settings_text = settings_text[:android_plugin.end()] + (
        '\\n    id("com.google.gms.google-services") version "4.6.0" apply false'
    ) + settings_text[android_plugin.end():]
settings.write_text(settings_text)

source_root = root / "android/app/src/main/kotlin"
candidates = list(source_root.rglob("MainActivity.kt"))
if not candidates:
    raise SystemExit("Generated MainActivity.kt was not found")
activity = candidates[0]
content = re.sub(r'^package .*$', 'package com.studypilot.android', activity.read_text(), count=1, flags=re.M)
target = source_root / "com/studypilot/android"
target.mkdir(parents=True, exist_ok=True)
(target / "MainActivity.kt").write_text(content)
if activity != target / "MainActivity.kt":
    activity.unlink()
    for parent in [activity.parent, *activity.parent.parents]:
        if parent == source_root or source_root not in parent.parents:
            break
        try:
            parent.rmdir()
        except OSError:
            break

config = root / "android/app/google-services.json"
config.parent.mkdir(parents=True, exist_ok=True)
shutil.copy2(root / "config/firebase/google-services.json", config)
