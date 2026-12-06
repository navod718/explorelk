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
  - Provided navigation test code and explanations for `test/widget_test.dart`, reviewed all 9 Dart files, and updated working documentation (`04`, `05`, `07`, `08`, `09`, `10`) for contributor review prior to committing/pushing (`ee14022`).

## 2026-12-04 — Destination Catalogue Step 1 (PROMPT 04)
- **Tool:** Google Antigravity IDE AI Assistant
- **Activities Assisted:**
  - Explaining Dart classes, `final` fields, `const` constructors, and immutable objects; reviewing `lib/models/destination.dart`.
- **Contributor Actions (Navod):**
  - Manually created `lib/models/destination.dart` and verified with `flutter analyze` (`No issues found`, `1.3s`).

## 2026-12-04 — Destination Catalogue Step 2 & Step 3 Prep (PROMPT 04)
- **Tools:** ChatGPT (shortened catalogue descriptions/location labels); Google Antigravity IDE AI Assistant (verifying tourism facts, querying Wikimedia Commons API/web for CC-licensed image metadata, creating `docs/11_image_attributions.md`).
- **Contributor Actions (Navod):**
  - Manually created `lib/data/destinations_data.dart` and verified with `flutter analyze` (`No issues found`, `1.3s`).
  - Downloaded all 8 verified images into `assets/images/`, verified dimensions/readability, registered `assets/images/` in `pubspec.yaml`, and ran `flutter pub get`.

## 2026-12-06 — Destination Catalogue Step 4 (PROMPT 04)
- **Tool:** Google Antigravity IDE AI Assistant
- **Activities Assisted:**
  - Explaining `Card`, `InkWell`, `ClipRRect`, `Image.asset`, `Expanded`, and `VoidCallback`; reviewing `lib/widgets/destination_card.dart`.
- **Contributor Actions (Navod):**
  - Manually created `lib/widgets/destination_card.dart` and verified with `flutter analyze` (`No issues found`, `18.8s`).

## 2026-12-06 — Destination Catalogue Steps 5–7 (PROMPT 04)
- **Tool:** Google Antigravity IDE AI Assistant
- **Activities Assisted:**
  - Guiding coordinated updates to `destination_details_screen.dart` and `explore_screen.dart`, reviewing implemented files, updating logs, and providing `test/widget_test.dart` catalogue/navigation tests.
- **Contributor Actions (Navod):**
  - Manually implemented `destination_details_screen.dart` and `explore_screen.dart`, ran `flutter analyze` (`2.1s`, no issues), and executed online + Airplane-mode offline manual testing on `emulator-5554`.
  - Replaced `test/widget_test.dart` with 5 catalogue/navigation tests (`5/5 passed`), ran final `flutter analyze` (`No issues found`), and reviewed documentation updates prior to commit approval.

## 2026-12-06 — Personal Saved Places & State Management (PROMPT 05)
- **Tool:** Google Antigravity IDE AI Assistant
- **Activities Assisted:**
  - Checking `provider` compatibility (`6.1.5+1`), designing `SavedPlace`, `MyPlacesViewModel`, `AddEditPlaceScreen`, `MyPlacesScreen`, and `DestinationDetailsScreen` `Save Place` integration, and drafting `test/widget_test.dart` tests.
  - Reviewing Milestones A–C and updating working documentation (`03`–`08`, `10`).
- **Contributor Actions (Navod):**
  - Installed `provider`, implemented Milestones A–C files, ran `flutter analyze` and `flutter test` at each milestone, and manually verified all `My Places`, form validation, CRUD, and `Save Place` flows on `emulator-5554`.
  - Updated `test/widget_test.dart` (`8/8 passed`, `6s`), ran final `flutter analyze` (`No issues found`, `45.9s`), and approved commit & GitHub push.
