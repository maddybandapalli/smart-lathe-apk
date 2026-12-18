#!/bin/sh
# Adds camera/mic permissions and allows http:// to your Pi/PC backend. Run after `npx cap add android`.
M=android/app/src/main/AndroidManifest.xml
grep -q "android.permission.CAMERA" $M || sed -i 's|<application|<uses-permission android:name="android.permission.CAMERA" />\n    <uses-permission android:name="android.permission.RECORD_AUDIO" />\n    <uses-permission android:name="android.permission.MODIFY_AUDIO_SETTINGS" />\n    <application android:usesCleartextTraffic="true"|' $M
echo "manifest patched"
