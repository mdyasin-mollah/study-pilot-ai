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
if "isCoreLibraryDesugaringEnabled" not in text:
    text = text.replace(
        "compileOptions {",
        "compileOptions {\n        isCoreLibraryDesugaringEnabled = true",
    )
if "desugar_jdk_libs" not in text:
    text += '\ndependencies { coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.5") }\n'
text = re.sub(
    r'kotlinOptions\s*\{\s*jvmTarget\s*=\s*JavaVersion\.VERSION_17\.toString\(\)\s*\}',
    '',
    text,
)
if "compilerOptions" not in text:
    text += '\nkotlin { compilerOptions { jvmTarget.set(org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17) } }\n'
app_gradle.write_text(text)

root_gradle = root / "android/build.gradle.kts"
root_text = root_gradle.read_text()
if "com.google.gms:google-services" not in root_text:
    root_text = (
        'buildscript {\n'
        '    repositories { google(); mavenCentral() }\n'
        '    dependencies { classpath("com.google.gms:google-services:4.6.0") }\n'
        '}\n\n'
    ) + root_text
root_gradle.write_text(root_text)

settings = root / "android/settings.gradle.kts"
settings_text = settings.read_text()
settings_text, kotlin_matches = re.subn(
    r'(id\("org\.jetbrains\.kotlin\.android"\)\s+version\s+")[^"]+("\s+apply false)',
    r'\g<1>2.4.21\g<2>',
    settings_text,
)
if kotlin_matches != 1:
    raise SystemExit("Could not update the generated Kotlin Android Gradle plugin version")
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
