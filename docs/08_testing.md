# 08 — Testing Plan (Working Notes)

> **Status:** Initial testing plan for student review (**only the default Flutter starter smoke test exists right now; feature tests are not yet implemented**).

## 1. Current Verified Test & Analysis Baseline
- **Directly Executed Automated Tests (`test/widget_test.dart`):** **2/2 passed** (`flutter test`):
  1. `Bottom navigation switches between Explore and My Places`
  2. `Secondary preview routes open and return`
- **Directly Executed Static Analysis (`flutter analyze`):** **No issues found** (`1.2s` on final foundation).
- **User-Confirmed Manual Emulator Verification (`emulator-5554`):**
  - App launched cleanly (`30s` debug build, `1,481ms` APK install); `Explore` selected by default.
  - `Explore` ↔ `My Places` tab switching passed; screen headings and selected tab indicators updated properly with no layout overflow.
  - Secondary preview route navigation and back return passed for `Destination Details`, `Add Place`, and `Travel Summary`.
- **Evidence Stored in Repository:** Source code, `test/widget_test.dart`, and documentation logs only. Emulator screenshots were shared externally with ChatGPT during testing and are **not** saved inside the local repository.
- **Not Yet Implemented / Not Tested:** Destination catalogue, CRUD operations, Firebase integration, and offline sync have **not** been tested yet.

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
