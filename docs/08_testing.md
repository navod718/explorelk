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
- **Directly Executed Static Analysis (`flutter analyze`):** **No issues found** (`1.4s` on final PROMPT 04 code).
- **Manual Emulator Verification (`emulator-5554`, PROMPT 04):**
  - *Screenshot-supported (external screenshots shared during testing; not saved inside local repository):* App launched, all 8 destination cards and photos displayed, horizontal category scroll and all 5 category filters worked, case-insensitive search (`sigiriya`), combined filter (`Heritage` + `galle`), empty state (`Heritage` + `mirissa`), `Yala National Park`, `Gregory Lake`, and `Dambulla Cave Temple` details displayed, and offline Airplane-mode restart + `Yala National Park` details + catalogue photos worked.
  - *User-confirmed manual results:* Remaining 5 destination details screens, back navigation, offline location search, offline category filtering, and restoring internet connection worked.
- **Not Yet Implemented / Not Tested:** Cloud Firestore CRUD operations, Firebase Auth, and Firestore offline synchronization have **not** been tested yet.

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
