# 07 — Development Log

> **Note:** Entries marked **[Retrospective]** summarize activities completed prior to repository documentation setup. Subsequent entries record verified workspace actions.

## [Retrospective] Initial Planning & Environment Preparation
- Reviewed CI6330 coursework brief with ChatGPT assistance.
- Calculated assigned domain using student ID digit-sum modulo 5 → verified **Travel / Tourism**.
- Evaluated multiple concepts and selected **ExploreLK** (simple offline Sri Lankan tourism companion).
- Discussed preliminary requirements: two main navigation tabs, at least five independent functional screens, and proposed Firebase + Provider + lightweight MVVM stack.
- Verified Flutter, Android development tools, and Git installation.
- Android emulator (`Medium_Phone_API_37.0`) initially crashed during startup, then started successfully on a subsequent attempt; Flutter detected `emulator-5554`.
- Created private GitHub repository `explorelk` with initial commit (`22a5b36 — Initial commit`) and `README.md`.

## 2026-12-04 — Repository Setup & Project Initialization
- Verified local environment in `D:\Esoft-work`:
  - Flutter `3.50.0` (stable), Dart `3.14.0`
  - Git `2.56.1.windows.1`
  - Android toolchain SDK `36.0.0`, connected emulator `emulator-5554` (Android 17 / API 37)
- Encountered GitHub authentication blocker during initial non-interactive clone attempt (`Repository not found` for private repo).
- Resolved repository access using temporary Git credential configuration (`git -c credential.helper= -c credential.helper=manager -c credential.username=navod718 -c http.extraHeader=`) without modifying global Git settings.
- Cloned repository to `D:\Esoft-work\explorelk`, verified `main` branch, `origin` remote, and preserved `22a5b36` (`Initial commit`) and `README.md`.
- Configured repository-local Git identity (`Navod <navoddaham718@gmail.com>`).
- Created initial planning and log files under `docs/`.
- Initialized Flutter starter project (`explorelk`) inside `D:\Esoft-work\explorelk` while preserving `README.md`, `docs/`, and `.git` history.
- Verified starter project with `flutter pub get`, `flutter analyze`, `flutter test`, and Android build/launch on `emulator-5554`.
