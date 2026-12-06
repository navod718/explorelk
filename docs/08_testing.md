# 08 — Testing Plan (Working Notes)

> **Status:** Initial testing plan for student review (**only the default Flutter starter smoke test exists right now; feature tests are not yet implemented**).

## 1. Current Verified Test & Analysis Baseline
- **Directly Executed Automated Tests (`test/widget_test.dart`):** **2/2 passed** (`flutter test`):
  1. `Bottom navigation switches between Explore and My Places`
  2. `Secondary preview routes open and return`
- **Directly Executed Terminal Results (`test/widget_test.dart`):** **5/5 passed** (`flutter test`):
  1. `Default Explore screen displays destination catalogue`
  2. `Case-insensitive search filters destinations`
  3. `Category filtering and combined search with empty state work`
  4. `Destination Details opens and returns to Explore`
  5. `Bottom navigation and My Places preview routes work`
- **Directly Executed Static Analysis (`flutter analyze`):** **No issues found** (`45.9s` final PROMPT 05 run).
- **Automated Widget Tests (`test/widget_test.dart`):** **8/8 passed** (`flutter test`, `6s`):
  1. `Default Explore screen displays destination catalogue`
  2. `Case-insensitive search filters destinations`
  3. `Category filtering and combined search with empty state work`
  4. `Destination Details opens and returns to Explore`
  5. `My Places empty state and Travel Summary route work`
  6. `AddEditPlaceScreen validates required fields`
  7. `Adding, editing, toggling visited, and deleting a place work`
  8. `Saving from Destination Details prevents duplicates`
- **Manual Emulator Verification (`emulator-5554`, PROMPT 05 Milestones A–C):**
  - *Screenshot-supported (external screenshots; not saved inside local repository):* `Save Place` button works, changes to `Saved`, and becomes disabled.
  - *User-confirmed manual results:* Saved destination appears in `My Places`, required-field validation works, adding a custom place works, editing a place works, marking a place visited works (and persists across tab switching), and both canceling and confirming deletion work.
- **Not Yet Implemented / Not Tested:** `TravelSummaryScreen` features, Cloud Firestore CRUD, Firebase Auth, and Firestore offline synchronization have **not** been tested yet (current saved places use temporary in-memory state).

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
