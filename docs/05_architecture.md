# 05 — Architecture Plan (Working Notes)

> **Status:** `lib/theme/`, `lib/screens/` (except `TravelSummaryScreen` placeholder), `lib/models/` (`Destination`, `SavedPlace`), `lib/data/destinations_data.dart`, `lib/widgets/destination_card.dart`, and `lib/viewmodels/my_places_viewmodel.dart` (`Provider` `ChangeNotifier` with **temporary non-persistent in-memory list**) are implemented; **`services/` and `repositories/` (Firebase Auth / Cloud Firestore) are not yet implemented**.

## 1. Architectural Pattern: Lightweight MVVM + Repository
We avoid complex enterprise patterns (such as BLoC/Clean Architecture with dozens of boilerplate files) and use a simple, readable 4-part separation:

1. **Models (`lib/models/`):** Plain Dart classes representing data (e.g., `Destination`, `SavedPlace`) with `fromMap` / `toMap` helpers.
2. **Services (`lib/services/`) & Repositories (`lib/repositories/`):**
   - **Services** talk directly to Firebase (Auth / Firestore) or local bundled data.
   - **Repositories** provide clean methods to the rest of the app (e.g., `fetchPlaces()`, `addPlace()`, `updatePlace()`, `deletePlace()`) so UI code never touches Firestore queries directly.
3. **ViewModels (`lib/viewmodels/`):** Classes extending `ChangeNotifier` (using `Provider`). They hold UI state (`isLoading`, `errorMessage`, lists, filters), call Repositories, and call `notifyListeners()` when data changes.
4. **Views / Screens & Widgets (`lib/screens/`, `lib/widgets/`):** Flutter UI widgets that display state from the ViewModel and forward user actions (button taps, form submits) to the ViewModel.

## 2. Proposed Folder Structure (`lib/`)
```text
lib/
├── main.dart                  # App entry point, Provider setup, MaterialApp theme
├── theme/
│   └── app_theme.dart         # Material 3 light theme & colour palette
├── models/
│   ├── destination.dart       # Catalogue destination model
│   └── saved_place.dart       # Personal saved place model
├── data/
│   └── destinations_data.dart # Curated offline Sri Lankan destination catalogue
├── services/
│   ├── auth_service.dart      # Firebase Anonymous Auth wrapper
│   └── firestore_service.dart # Cloud Firestore wrapper
├── repositories/
│   ├── destination_repository.dart
│   └── saved_place_repository.dart
├── viewmodels/
│   ├── explore_viewmodel.dart
│   └── my_places_viewmodel.dart
├── widgets/
│   └── destination_card.dart  # Custom reusable UI component
└── screens/
    ├── home_shell.dart        # 2-tab BottomNavigationBar host
    ├── explore_screen.dart
    ├── my_places_screen.dart
    ├── destination_details_screen.dart
    ├── add_edit_place_screen.dart
    └── travel_summary_screen.dart
```

## 3. Screen Responsibilities
- **`HomeShell`:** Holds the 2-tab `NavigationBar` (`Explore`, `My Places`) and preserves tab state.
- **`ExploreScreen`:** Reads from `ExploreViewModel` to display, search, and filter the offline Sri Lankan catalogue.
- **`MyPlacesScreen`:** Reads from `MyPlacesViewModel` to list saved places, filter by visit status, toggle visited, delete places, and navigate to Add/Edit or Travel Summary.
- **`DestinationDetailsScreen`:** Displays one `Destination` and calls `MyPlacesViewModel` to save it to the user's personal list.
- **`AddEditPlaceScreen`:** Validates form inputs and calls `MyPlacesViewModel.addPlace(...)` or `updatePlace(...)`.
- **`TravelSummaryScreen`:** Computes/displays totals, visited/remaining counts, progress bar, and category counts from `MyPlacesViewModel`.

## 4. State Management & Error Handling
- **State Management:** `MultiProvider` at the app root providing `ExploreViewModel` and `MyPlacesViewModel`.
- **Error Handling:** ViewModels catch repository/Firebase exceptions, store a beginner-friendly `errorMessage` string, and let the screen show a clear message instead of crashing.
- **Catalogue Independence:** Local destination catalogue browsing (`Explore` and `Destination Details`) operates independently of Firebase Anonymous Authentication, so users can browse Sri Lankan destinations even if initial Firebase authentication has not yet completed offline.
- **Anonymous Auth Evaluation:** Firebase Anonymous Auth avoids forcing a login screen (preserving the 2-tab tourism UX), but has a key limitation: **saved data is tied to that app installation**. Clearing app data or reinstalling creates a new anonymous UID, which causes loss of access to previous personal records. This limitation should be documented in the final report.
