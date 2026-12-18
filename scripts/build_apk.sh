#!/bin/sh
# Local build. Needs Node 18+, JDK 17 and the Android SDK (Android Studio installs it).
set -e
npm install
sh scripts/prepare_web.sh
[ -d android ] || npx cap add android
sh scripts/patch_manifest.sh
npx cap sync android
cd android && ./gradlew assembleDebug
echo "APK: android/app/build/outputs/apk/debug/app-debug.apk"
