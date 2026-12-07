# 09 — Issues and Fixes

## Issue 1: Android Emulator Startup Crash (`ColorBufferGl` / `DisplaySurfaceGlContextHelper`)
- **Symptom:** Starting `Medium_Phone_API_37.0` crashed in `ColorBufferGl:421` (`Failed to import external memory object with error: 1281` / `DisplaySurfaceGlContextHelper context was preempted`) on this dual-GPU (NVIDIA + AMD) system when opening the standalone Qt OpenGL window (`Failed to load opengl32sw`).
- **Resolution:** Launching headless with `-gpu swiftshader -no-window -no-snapshot-load` bypassed the Qt window GL interop crash and booted `emulator-5554` (`sys.boot_completed = 1`) for ADB/Flutter testing. For GUI usage, launching via Android Studio's embedded emulator pane avoids the standalone Qt window crash.

## Issue 2: GitHub Private Repository Authentication Failure
- **Symptom:** Initial non-interactive repository access (`git ls-remote` with `GIT_TERMINAL_PROMPT=0`) returned `remote: Repository not found` for the private repository `https://github.com/navod718/explorelk.git`.
- **Workaround Applied:** Repository access and cloning succeeded using a temporary per-command Git credential configuration:
  `git -c credential.helper= -c credential.helper=manager -c credential.username=navod718 -c http.extraHeader=`
- **Global Settings:** Global Git settings were left unmodified; repository-local `user.name` and `user.email` were configured in `D:\Esoft-work\explorelk`.
- **Root Cause Status:** Underlying authentication conflict not conclusively identified.

## Non-Blocking Observation: Visual Studio Warning in `flutter doctor`
- **Observation:** `flutter doctor` reports Visual Studio is not installed (needed only for Windows desktop builds).
- **Action:** Ignored, as the coursework target platform is Android.

## Observation 3: `package:material_ui/material_ui.dart` in Flutter 3.50.0
- **Observation:** Flutter 3.50.0 starter templates import `package:material_ui/material_ui.dart` (`material_ui: ^1.1.0` in `pubspec.yaml`).
- **Action:** Verified against official documentation and retained across all foundation files instead of downgrading or migrating.

## Observation 4: Flutter Upgrade Notification (PROMPT 04)
- **Observation:** A Flutter SDK upgrade notification appeared during Step 4 (`flutter analyze`).
- **Action:** Ignored per project constraints; Flutter `3.50.0` and Dart `3.14.0` were retained without upgrading.

## Issue 5: Windows Kotlin Incremental Cache Lock During Release Build
- **Symptom:** `flutter build apk --release` failed in `:firebase_core:compileReleaseKotlin` (`Could not close incremental caches ... class-fq-name-to-source.tab`).
- **Resolution:** Added `kotlin.incremental=false` to `android/gradle.properties`, after which `assembleRelease` succeeded (`114.7s`).

## Observation 6: `flutter pub add` Exit Code 1 on Windows (Developer Mode Symlinks)
- **Symptom:** `flutter pub add firebase_core firebase_auth cloud_firestore` updated `pubspec.yaml`, `pubspec.lock`, and `.dart_tool/package_config.json`, then exited with code `1` (`Building with plugins requires symlink support. Please enable Developer Mode`).
- **Impact:** Affects Windows desktop plugin symlink creation only; Android builds, `flutter analyze`, and `flutter test` resolve and pass normally.

## Issue 7: `admin-restricted-operation` on `explorelk-3542f` Anonymous Auth
- **Symptom:** Initial live emulator testing on `explorelk-3542f` logged `FirebaseAuthException: admin-restricted-operation`.
- **Resolution:** Contributor enabled **Anonymous** sign-in in Firebase Console for `explorelk-3542f`. Subsequent release APK verification confirmed anonymous user creation, live Firestore CRUD, restart persistence, and offline sync. Also updated `MyPlacesScreen` error banner to `tertiary`/`onTertiary` for readable contrast.
