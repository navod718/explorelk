# 10 — AI Assistance Log

> **Purpose:** Maintain transparent, accurate records of AI assistance versus contributor actions for coursework integrity.

## Retrospective AI Assistance *(Prior to Workspace Setup)*
- **Tool:** ChatGPT
- **Activities Assisted:**
  - Reviewing the CI6330 coursework brief and calculating domain (Travel / Tourism).
  - Brainstorming application concepts and selecting **ExploreLK**.
  - Discussing preliminary requirements and proposed stack (2 tabs, 5+ screens, Firebase, Provider, lightweight MVVM).

## 2026-12-04 — Project Initialization (PROMPT 01)
- **Tool:** Google Antigravity IDE AI Assistant
- **Activities Assisted:**
  - Environment verification, initial `docs/` drafting, Flutter starter initialization (`flutter create`), verification (`pub get`, `analyze`, `test`, emulator launch), and staging/committing/pushing after contributor approval (`ae0ddc9`, `05119b0`).
- **Contributor Actions (Navod):**
  - Created private repo (`22a5b36`), resolved GitHub auth, cloned repository, configured local Git identity, reviewed files, accepted commit email metadata terms, and approved commits/push.

## 2026-12-04 — Requirements, UI/UX & Architecture Planning (PROMPT 02)
- **Tool:** Google Antigravity IDE AI Assistant
- **Activities Assisted:**
  - Evaluating the refined five-screen structure, Material 3 colour palette contrast, conceptual wireframes, lightweight MVVM + Provider + Repository architecture, Firestore schema/security rules, offline sync limitations, and initial testing plan.
  - Preparing working documentation files (`02`–`08`, `10`) for student review.
- **Contributor Actions (Navod):**
  - Reviewing design choices, confirming scope/palette/architecture preferences, and providing explicit approval before documentation commits or code implementation begin.

## 2026-12-04 — Application Foundation Step 1 (PROMPT 03)
- **Tool:** Google Antigravity IDE AI Assistant
- **Activities Assisted:**
  - Explaining `AppTheme`, `ThemeData`, `ColorScheme.light`, and `MaterialApp` theming concepts and providing a starter snippet.
  - Reviewing the student's Step 1 implementation.
- **Contributor Actions (Navod):**
  - Manually created `lib/theme/app_theme.dart` and updated `lib/main.dart`.
  - Ran `flutter analyze`, built and launched on `emulator-5554`, visually verified the theme, and manually tested the starter counter.

## 2026-12-04 — Application Foundation Step 2 (PROMPT 03)
- **Tool:** Google Antigravity IDE AI Assistant
- **Activities Assisted:**
  - Explaining `StatefulWidget`, `State`, `setState`, `Scaffold`, `NavigationBar`, and `NavigationDestination` and providing step-by-step guidance.
  - Reviewing Step 2 code and recording verification results.
- **Contributor Actions (Navod):**
  - Manually created `lib/screens/home_shell.dart` and updated `lib/main.dart` to connect `HomeShell`.
  - Ran `flutter analyze`, built and launched on `emulator-5554`, and manually verified tab switching and layout.

## 2026-12-04 — Application Foundation Step 3: Screen Foundations & Testing (PROMPT 03)
- **Tool:** Google Antigravity IDE AI Assistant
- **Activities Assisted:**
  - Guiding creation of the five screen foundation files and `Navigator.push` preview routes one action at a time.
  - Reviewing each file and recording manual verification results.
- **Contributor Actions (Navod):**
  - Manually created `destination_details_screen.dart`, `add_edit_place_screen.dart`, `travel_summary_screen.dart`, `explore_screen.dart`, and `my_places_screen.dart`, and connected them in `home_shell.dart`.
  - Replaced `test/widget_test.dart` with navigation tests (`2/2 passed`) and ran `flutter analyze` and manual `emulator-5554` verification across all 5 screens and back navigation.
- **Additional AI Assistance (Final Foundation Review):**
  - Provided navigation test code and explanations for `test/widget_test.dart`, reviewed all 9 Dart files, and updated working documentation (`04`, `05`, `07`, `08`, `09`, `10`) for contributor review prior to committing/pushing.
