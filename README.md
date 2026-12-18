# Smart Lathe Android app (Capacitor)
Wraps the monitor UI in a native Android app: live camera, phone accelerometer vibration, and sensor/model data from your Python backend.
## Easiest: build the APK in the cloud (no Android Studio)
1. Create a free GitHub repo and upload this folder's contents (keep the .github folder).
2. Open the repo's Actions tab, run "Build APK", wait about 5 minutes.
3. Download the `smart-lathe-apk` artifact, unzip it, send app-debug.apk to your phone and install it
   (allow "Install unknown apps" when asked).
## Or build locally
`sh scripts/build_apk.sh` (Node 18+, JDK 17, Android SDK).
## Use it
Start the Python backend from smart_lathe_app/backend (`SENSOR_MODE=sim uvicorn main:app --host 0.0.0.0 --port 8000`),
then in the app enter `http://<computer-or-pi-ip>:8000` under "Raspberry Pi connection". Empty = demo mode.

## Fully on the phone (no Pi or PC)
Leave "Raspberry Pi connection" empty. The build bundles your TFLite model and a WASM TFLite runtime into the app,
so classification runs on the phone. Vibration comes from the phone accelerometer (processed in JavaScript), and
you can type the lathe temperature from a thermometer (phones have no sensor for it). Check the top banner:
"Running on this phone" means the model loaded; "On-device model unavailable" means it fell back to demo values.
