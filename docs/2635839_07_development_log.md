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
- Drafted `2635839_04_ui_ux_design.md`, `2635839_05_architecture.md`, `2635839_06_database_design.md`, and `2635839_08_testing.md`, and updated `2635839_02_project_proposal.md` and `2635839_03_requirements.md`.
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
- Note: Local branch `main` includes two local commits ahead of `origin/main` (`dabb115` at `2026-12-04 07:45:12 +0530` — `feat: initialize Flutter app theme and core documentation files`, and `3eec0e5` at `2026-12-04 07:54:59 +0530` — `feat: add HomeShell screen with bottom navigation bar`, both authored/committed as `Navod <navoddaham718@gmail.com>`). Their exact trigger (IDE vs CLI) is not recorded in Git metadata, and their contents match the Step 1–2 work. Remaining foundation changes were committed and pushed in `ee14022`.

## 2026-12-04 — Destination Catalogue Step 1: Destination Model (PROMPT 04)
- Contributor created `lib/models/destination.dart` with immutable `final` fields (`id`, `name`, `location`, `category`, `description`, `imageAsset`) and a `const` constructor.
- Verified with `flutter analyze` (`No issues found`, `1.3s`).

## 2026-12-04 — Destination Catalogue Step 2: Local Catalogue Data (PROMPT 04)
- Contributor created `lib/data/destinations_data.dart` with `destinationCategories` and 8 Sri Lankan `Destination` entries (`sigiriya`, `nine_arch_bridge`, `galle_fort`, `mirissa_beach`, `temple_of_the_tooth`, `yala_national_park`, `gregory_lake`, `dambulla_cave_temple`).
- Noted that descriptions were shortened and some location labels simplified (e.g., `Matale`, `Mirissa`) with ChatGPT assistance.
- Verified with `flutter analyze` (`No issues found`, `1.3s`).

## 2026-12-04 — Destination Catalogue Step 3: Licensed Images & Asset Registration (PROMPT 04)
- Contributor downloaded all 8 verified Wikimedia Commons images into `assets/images/` (~2.15 MB total) and verified image readability and dimensions (`960px` width).
- Contributor registered `assets/images/` in `pubspec.yaml` (preserving existing dependencies/constraints and simplifying comments) and ran `flutter pub get` successfully.
- Image attribution details recorded in `docs/2635839_11_image_attributions.md`.
- Note: On-screen image rendering and offline catalogue browsing are not yet tested (UI implementation starts in Step 4).

## 2026-12-06 — Destination Catalogue Step 4: DestinationCard Widget (PROMPT 04)
- Contributor created `lib/widgets/destination_card.dart` (`StatelessWidget`) displaying an `80x80` rounded `Image.asset` thumbnail, destination name, location, category, and chevron icon inside a `Card` + `InkWell`.
- Verified with `flutter analyze` (`No issues found`, `18.8s`). Flutter upgrade notification was ignored.

## 2026-12-06 — Destination Catalogue Steps 5–6: Explore & Details Screens (PROMPT 04)
- Contributor updated `lib/screens/destination_details_screen.dart` to accept `required Destination destination` and display its photo, category chip, name, location, and description (with no fake Save button).
- Contributor updated `lib/screens/explore_screen.dart` (`StatefulWidget`) with `TextField` search (case-insensitive), horizontal `ChoiceChip` category filters, combined search + category filtering, `ListView.builder` of `DestinationCard` widgets, `'No destinations found'` empty state, and `Navigator.push` to `DestinationDetailsScreen`.
- Verified with `flutter analyze` (`No issues found`, `2.1s`) and online + Airplane-mode offline manual testing on `emulator-5554`.
- Contributor updated `test/widget_test.dart` with 5 automated tests covering default Explore catalogue, case-insensitive search, category filtering + combined search + empty state, Destination Details + back navigation, and bottom navigation + My Places preview routes.
- Final PROMPT 04 verification: `flutter test` (`5/5 All tests passed!`) and `flutter analyze` (`No issues found!`, `1.4s`).

## 2026-12-06 — Personal Saved Places & State Management (PROMPT 05 Milestones A–C)
- **Milestone A:** Added `provider: ^6.1.5+1` in `pubspec.yaml`, created `lib/models/saved_place.dart` and `lib/viewmodels/my_places_viewmodel.dart` (temporary non-persistent in-memory storage until Firestore is connected), and wired `ChangeNotifierProvider` in `lib/main.dart`. Verified `flutter analyze` (`2.1s`, 0 issues) and `flutter test` (`5/5 passed`).
- **Milestone B:** Replaced `lib/screens/add_edit_place_screen.dart` (reusable validated form with prepopulation in edit mode) and `lib/screens/my_places_screen.dart` (empty state, `Add Place`, `Travel Summary` button, visited `Checkbox`, edit, delete with `AlertDialog` confirmation). Verified `flutter analyze` (`1.8s`, 0 issues).
- **Milestone C:** Updated `lib/screens/destination_details_screen.dart` with `Save Place` button connected to `MyPlacesViewModel.saveFromDestination` and duplicate-save prevention (`Saved` disabled state). Verified `flutter analyze` (`2.4s`, 0 issues) and manual emulator tests.
- **Note:** `TravelSummaryScreen` remains a temporary placeholder.
- **Milestone D:** Contributor updated `test/widget_test.dart` with 8 automated tests covering Explore catalogue/filters/details, My Places empty state, Travel Summary route, Add/Edit validation, CRUD flows, and duplicate-save prevention.
- **Final PROMPT 05 Verification:** `flutter test` passed (`8/8`, `6s`) and `flutter analyze` passed (`No issues found`, `45.9s`).

## 2026-12-07 — Travel Summary, Android Release Permission & Firebase Prep (PROMPT 06)
- Checked Firebase CLI (`15.38.1`) and FlutterFire CLI (`1.5.0`); `firebase.cmd login:list` reported no authorized Google account (`firebase login` required).
- Implemented `lib/screens/travel_summary_screen.dart` displaying total saved places, visited places, remaining places, and `LinearProgressIndicator`.
- Added `android.permission.INTERNET` to `android/app/src/main/AndroidManifest.xml` for release APK readiness.
- Created `firestore.rules` restricting `users/{userId}/places/{placeId}` to `request.auth != null && request.auth.uid == userId` and denying all other access.
- Updated `test/widget_test.dart` for `TravelSummaryScreen`; verified `flutter analyze` (`No issues found`, `55.7s`) and `flutter test` (`9/9 All tests passed!`).
- Attempted `firebase.cmd projects:create explorelk-travel-lk --display-name "ExploreLK"`; failed with `Callers must accept Terms of Service` (`firebase-debug.log` inspected and removed).
- Created `lib/repositories/saved_place_repository.dart` (`SavedPlaceRepository` + `InMemorySavedPlaceRepository`) and updated `MyPlacesViewModel` for non-blocking repository calls and error handling; re-verified `flutter analyze` (`No issues found`, `1.6s`) and `flutter test` (`9/9 All tests passed!`).
- Diagnosed Android emulator crash (`ColorBufferGl:421` / `DisplaySurfaceGlContextHelper` on dual-GPU host) and booted `emulator-5554` cleanly using `-gpu swiftshader -no-window -no-snapshot-load`; verified `flutter run -d emulator-5554` (`assembleDebug` 39.7s, APK install 2,517ms, clean launch).
- Added Firebase packages (`firebase_core: ^5.2.0`, `firebase_auth: ^7.1.0`, `cloud_firestore: ^7.2.0`) and created `lib/services/firebase_service.dart` + `lib/repositories/firestore_saved_place_repository.dart` ready for `flutterfire configure` once the Firebase project is created.
- Renamed coursework documentation files in `docs/` with the `2635839_` student ID prefix.
- Added `kotlin.incremental=false` to `android/gradle.properties` to resolve Kotlin incremental cache lock; built fallback release APK (`flutter build apk --release`, `114.7s`, `50.9MB`), copied to `2635839_ExploreLK.apk`, and verified release install & launch on `emulator-5554`.
- Identified `ExploreLK` Firebase project (`explorelk-3542f`), re-ran `flutterfire configure` for `explorelk-3542f` (replacing earlier `flutter-coursework-293a8` config), deployed `firestore.rules` to `explorelk-3542f`, and wired `FirebaseService` + `FirestoreSavedPlaceRepository` in `lib/main.dart`.
- Fixed error notice card contrast in `lib/screens/my_places_screen.dart` (`tertiary`/`onTertiary`) and added 2 unit/widget tests in `test/widget_test.dart`; verified `flutter analyze` (`No issues found`, `3.0s`) and `flutter test` (`11/11 All tests passed!`).
- Tested on `emulator-5554`: `FirebaseApp` initialized, while `signInAnonymously()` returned `admin-restricted-operation` because Anonymous sign-in is not yet enabled on `explorelk-3542f`.

## 2026-12-08 — Live Firebase Verification & Final Release APK (PROMPT 06)
- Contributor enabled Anonymous Authentication on `explorelk-3542f`.
- Built final release APK (`flutter build apk --release`, `49.1s`, `51.5 MB`) and saved submission copy to `D:\Esoft-work\explorelk\2635839_ExploreLK.apk`.
- Verified live Anonymous Auth (`firebase.cmd auth:export`: 1 user created), Firestore CRUD (`Save Place`, `Add Place`, `Edit Place`, `Visited` toggle, `Delete` with confirmation), restart persistence across `am force-stop`, `Travel Summary` counts (`100% completed`), and Airplane-mode offline add + reconnect sync on `emulator-5554`.
- Added `*.apk` to `.gitignore` so binary APKs are excluded from Git commits.
