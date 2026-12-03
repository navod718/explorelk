# 08 — Testing Plan (Working Notes)

> **Status:** Initial testing plan for student review (**only the default Flutter starter smoke test exists right now; feature tests are not yet implemented**).

## 1. Current Verified Test Baseline
- `test/widget_test.dart` (default Flutter counter smoke test): **1/1 passed** during initialization (`05119b0`).
- `flutter analyze`: **0 issues** on starter project.

## 2. Planned Unit Tests *(To Be Written During Implementation)*
- **Models (`SavedPlace`, `Destination`):**
  - Verify `toMap()` and `fromMap()` serialization/deserialization and default values (`isVisited == false`).
- **ViewModels (`ExploreViewModel`, `MyPlacesViewModel`):**
  - Verify keyword search and category filtering on the destination catalogue.
  - Verify visit-status filtering (`All`, `Visited`, `To Visit`).
  - Verify `TravelSummary` calculations (total count, visited count, remaining count, category breakdown).
  - Verify error-state handling when a repository call fails.

## 3. Planned Widget Tests *(To Be Written During Implementation)*
- **`DestinationCard` (Custom Component):** Renders name, location, category badge, and optional status indicator.
- **`AddEditPlaceScreen` Validation:** Submitting empty name or location triggers validation error messages and blocks save.
- **Navigation Shell:** Switching between `Explore` and `My Places` bottom tabs renders the expected screens.

## 4. Planned Manual Emulator Verification (`emulator-5554`)
- **Offline Catalogue:** Browse and search destinations with Wi-Fi / mobile data disabled.
- **Offline CRUD & Sync:** Add, edit, toggle visited, and delete a saved place while offline; verify local pending-sync indicator; re-enable network and confirm changes sync to Firestore.
- **UI States:** Verify loading, empty, and error states on screen.
