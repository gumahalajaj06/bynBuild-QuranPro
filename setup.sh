#!/usr/bin/env bash
# Generates the Android host project and applies the audio/background setup.
set -e
cd "$(dirname "$0")"
flutter create --org com.gumah --project-name quran_app --platforms=android .
cp android_overrides/AndroidManifest.xml android/app/src/main/AndroidManifest.xml
mkdir -p android/app/src/main/kotlin/com/gumah/quran_app
cp android_overrides/MainActivity.kt android/app/src/main/kotlin/com/gumah/quran_app/MainActivity.kt
flutter pub get
echo ""
echo "Done. Connect a device and run:  flutter run"
