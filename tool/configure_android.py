from pathlib import Path
import re
import shutil

root = Path(__file__).resolve().parents[1]
gradle = root / "android/app/build.gradle.kts"
text = gradle.read_text()
text = re.sub(r'namespace\s*=\s*"[^"]+"', 'namespace = "com.studypilot.android"', text)
text = re.sub(r'applicationId\s*=\s*"[^"]+"', 'applicationId = "com.studypilot.android"', text)
gradle.write_text(text)

source_root = root / "android/app/src/main/kotlin"
old = source_root / "com/studypilot/study_pilot_ai"
activity = old / "MainActivity.kt"
if not activity.exists():
    candidates = list(source_root.rglob("MainActivity.kt"))
    if not candidates:
        raise SystemExit("Generated MainActivity.kt was not found")
    activity = candidates[0]
content = activity.read_text().replace(
    "package com.studypilot.study_pilot_ai",
    "package com.studypilot.android",
)
target = source_root / "com/studypilot/android"
target.mkdir(parents=True, exist_ok=True)
(target / "MainActivity.kt").write_text(content)
if activity.parent != target:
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
