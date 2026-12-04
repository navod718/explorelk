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
