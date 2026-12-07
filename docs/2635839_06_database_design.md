# 06 — Database & Offline Data-Flow Design (Working Notes)

> **Status:** Implemented and verified on Firebase project `explorelk-3542f` (`users/{uid}/places/{placeId}` with Firestore offline persistence, deployed `firestore.rules`, and `SavedPlace.toMap()` omitting duplicate `id`).

## 1. Two Data Sources
1. **Destination Catalogue (Local / Offline-First):**
   - Stored as curated Dart data (`lib/data/destinations_data.dart`) with locally bundled, appropriately licensed images in `assets/images/`.
   - **Why local:** Ensures the **Explore** screen and **Destination Details** images load immediately even with zero internet connectivity.
2. **Personal Saved Places (Firebase Cloud Firestore):**
   - Stored per user in Cloud Firestore under:
     `users/{uid}/places/{placeId}`

## 2. Proposed Data Models & Fields

### `Destination` (Catalogue Item)
- `id`: `String` (unique catalogue ID, e.g., `sigiriya`)
- `name`: `String` (e.g., `Sigiriya Rock Fortress`)
- `location`: `String` (e.g., `Matale`)
- `category`: `String` (e.g., `Heritage`, `Beach`, `Nature`, `Hill Country`)
- `description`: `String`
- `imageAsset`: `String` (local asset path)

### `SavedPlace` (Firestore Document in `users/{uid}/places/{placeId}`)
- `id`: `String` (Firestore document ID)
- `name`: `String` (required)
- `location`: `String` (required)
- `category`: `String` (required)
- `notes`: `String` (personal travel notes; optional)
- `isVisited`: `bool` (`false` by default)
- `sourceDestinationId`: `String?` (nullable; links back to catalogue item if saved from Explore)
- `createdAt`: `Timestamp` / `DateTime`
- `updatedAt`: `Timestamp` / `DateTime`

## 3. CRUD Operations Mapped to User Features
- **Create:**
  - Tap **Save to My Places** on `Destination Details` → creates a `SavedPlace` document.
  - Submit **Add/Edit Place** in create mode → creates a custom `SavedPlace` document.
- **Read:**
  - **My Places** listens to `users/{uid}/places` ordered by `updatedAt` (filtered locally by `All` / `Visited` / `To Visit`).
  - **Travel Summary** reads the same list to compute totals and category counts.
- **Update:**
  - Toggle visited status directly or edit fields in **Add/Edit Place** (edit mode) → updates the Firestore document.
- **Delete:**
  - Delete a saved place from **My Places** (with confirmation dialog) → deletes the Firestore document.

## 4. Offline Persistence, Sync Feedback & Limitations
- **Firestore Offline Persistence:** Enabled by default on Android/iOS in `cloud_firestore`. Reads return cached documents while offline; writes (create/update/delete) are queued locally and automatically synced when connectivity returns.
- **Pending Synchronization Feedback:** Firestore document snapshots expose `metadata.hasPendingWrites`. The UI can show a subtle "Saved locally (pending sync)" badge/indicator when `hasPendingWrites == true`.
- **Initial Authentication Connectivity Requirement:**
  - Firebase Anonymous Authentication requires an internet connection **on the very first app launch** to obtain a `uid`. Once signed in, Firebase caches the auth session locally so subsequent offline launches work.
  - **Fallback plan:** Local catalogue browsing (`Explore` and `Destination Details`) is independent of Firebase authentication and remains fully usable offline. If the first launch is completely offline, display a clear message asking the user to connect once to initialize personal cloud sync.
- **Anonymous Auth Data-Access Limitation:**
  - Because anonymous accounts are tied to the current app installation, **clearing application data or reinstalling the app generates a new anonymous UID and loses access to previous personal records** (unless account linking is added in a future version).
- **Conflict Handling Limitations:**
  - Cloud Firestore uses **last-write-wins** at the document level. Because anonymous auth is single-device by default, multi-device write conflicts are unlikely, though this limitation should be noted in technical documentation.

## 5. Firestore Security Rules Requirements *(Proposed)*
Ensure each anonymous user can only read/write their own `places` subcollection:
```text
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId}/places/{placeId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```
