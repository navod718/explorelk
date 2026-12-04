# 07 — Development Log

> **Note:** Entries marked **[Retrospective]** summarize activities completed prior to repository documentation setup. Subsequent entries record verified workspace actions.

## [Retrospective] Initial Planning & Environment Preparation
- Reviewed CI6330 coursework brief with ChatGPT assistance.
- Calculated assigned domain using student ID digit-sum modulo 5 → verified **Travel / Tourism**.
- Evaluated multiple concepts and selected **ExploreLK** (simple offline Sri Lankan tourism companion).
- Verified Flutter, Android development tools, and Git installation.
- Android emulator (`Medium_Phone_API_37.0`) initially crashed during startup, then started successfully on a subsequent attempt; Flutter detected `emulator-5554`.
- Created private GitHub repository `explorelk` with initial commit (`22a5b36 — Initial commit`) and `README.md`.

## 2026-12-04 — Repository Setup, Flutter Initialization & GitHub Upload (PROMPT 01)
- Verified local environment (`Flutter 3.50.0`, `Dart 3.14.0`, `Git 2.56.1.windows.1`, Android SDK `36.0.0`, `emulator-5554`).
- Resolved GitHub private repo access using temporary per-command credential configuration without modifying global Git settings.
- Cloned repository to `D:\Esoft-work\explorelk` and configured local Git identity (`Navod`).
- Created initial planning docs (`docs/`) and committed: `ae0ddc9 — docs: record initial project planning and setup`.
- Initialized Flutter starter project (`flutter create --project-name explorelk .`), verified `flutter pub get`, `flutter analyze` (0 issues), `flutter test` (1/1 passed), and Android debug build & launch on `emulator-5554`.
- Committed Flutter starter project: `05119b0 — chore: initialize Flutter project`.
- Pushed `ae0ddc9` and `05119b0` to `origin/main` and verified remote synchronization.

## 2026-12-04 — Requirements, UI/UX Design & Architecture Review (PROMPT 02)
- Reviewed assignment criteria against proposed ExploreLK scope.
- Refined the five-screen structure: `Explore`, `My Places`, `Destination Details`, `Add/Edit Place` (unified form), and `Travel Summary`.
- Evaluated the nature-inspired Material 3 colour palette for text contrast and accessibility.
- Planned beginner-friendly lightweight MVVM + Provider + Repository architecture and `users/{uid}/places/{placeId}` Firestore schema with offline persistence.
- Drafted `04_ui_ux_design.md`, `05_architecture.md`, `06_database_design.md`, and `08_testing.md`, and updated `02_project_proposal.md` and `03_requirements.md`.
- **No application code, packages, or Firebase configuration were modified in this stage.**

## 2026-12-04 — Application Foundation Step 1: Material 3 Theme (PROMPT 03)
- Contributor created `lib/theme/app_theme.dart` with the ExploreLK Material 3 light theme (`#125D4D`, `#A6D4A7`, `#EFC477`, `#F9FAF6`, `#193C30`) and rounded `CardThemeData`.
- Contributor updated `MaterialApp` in `lib/main.dart` to use `AppTheme.lightTheme` and `title: 'ExploreLK'`.
- Verified with `flutter analyze` (No issues found, 3.7s), Android debug build (22.3s), APK install & launch on `emulator-5554`, and manual counter test (0 to 27).

## 2026-12-04 — Application Foundation Step 2: Two-Tab Navigation Shell (PROMPT 03)
- Contributor created `lib/screens/home_shell.dart` with `HomeShell` (`StatefulWidget`, `NavigationBar` with `Explore` and `My Places` tabs).
- Contributor connected `HomeShell` as `home` in `lib/main.dart` and removed the default starter counter code.
- Verified with `flutter analyze` (No issues found, 2.0s), Android debug build (22.3s), APK install (2,802ms), launch on `emulator-5554`, manual tab switching (`Explore` ↔ `My Places`), heading/indicator updates, and no layout overflow.

## 2026-12-04 — Application Foundation Step 3: Five Screen Foundations & Routes (PROMPT 03)
- Contributor created placeholder foundations for all five planned screens:
  - `lib/screens/destination_details_screen.dart`
  - `lib/screens/add_edit_place_screen.dart`
  - `lib/screens/travel_summary_screen.dart`
  - `lib/screens/explore_screen.dart`
  - `lib/screens/my_places_screen.dart`
- Contributor connected `ExploreScreen` and `MyPlacesScreen` in `lib/screens/home_shell.dart` and wired `Navigator.push` preview routes to the three secondary screens.
- Verified with `flutter analyze` (No issues found, 59.4s), Android debug build (30s), APK install (1,481ms), and manual emulator testing across all 5 screens and back navigation.
- Contributor replaced the starter counter test in `test/widget_test.dart` with 2 automated navigation widget tests (`Bottom navigation switches between Explore and My Places` and `Secondary preview routes open and return`).
- Final foundation verification: `flutter analyze` passed (`No issues found!`, `1.2s`) and `flutter test` passed (`2/2 All tests passed!`).
- Note: Local branch `main` includes two local commits ahead of `origin/main` (`dabb115` at `2026-12-04 07:45:12 +0530` — `feat: initialize Flutter app theme and core documentation files`, and `3eec0e5` at `2026-12-04 07:54:59 +0530` — `feat: add HomeShell screen with bottom navigation bar`, both authored/committed as `Navod <navoddaham718@gmail.com>`). Their exact trigger (IDE vs CLI) is not recorded in Git metadata, and their contents match the Step 1–2 work. Remaining foundation changes are unstaged/untracked awaiting contributor approval.
