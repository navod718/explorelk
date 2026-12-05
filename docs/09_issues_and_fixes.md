# 09 — Issues and Fixes

## Issue 1: Android Emulator Initial Startup Crash *(Retrospective)*
- **Symptom:** The Android emulator (`Medium_Phone_API_37.0`) crashed during its initial startup attempt.
- **Resolution:** A subsequent startup attempt succeeded, and Flutter detected `emulator-5554` (Android 17 / API 37).
- **Root Cause Status:** Unconfirmed.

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
