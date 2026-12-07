# 03 — Requirements (Working Notes)

> **Status:** Working requirements (**FR1, FR2, FR4, FR5, and FR6 Cloud Firestore persistence/sync implemented & verified**; **FR3 visit-status filter tabs and Travel Summary category breakdown omitted to keep scope minimal**; lecturer confirmation items preserved below).

## 1. Functional Requirements

### FR1 — Destination Catalogue & Discovery (Explore Screen) *(Implemented)*
- Display a curated list of 8 Sri Lankan tourist destinations using locally bundled, appropriately licensed images (`assets/images/`).
- Support real-time case-insensitive keyword search (by destination name or location).
- Support category filtering (`All`, `Heritage`, `Culture`, `Nature`, `Beach`, `Wildlife`).
- Tapping a destination opens **Destination Details**.

### FR2 — Destination Details & Saving (Destination Details Screen) *(Implemented In-Memory)*
- Display destination photograph, name, location, category, and description.
- Allow the user to save the destination into **My Places** via `MyPlacesViewModel` (preventing duplicate catalogue saves and disabling the button as `Saved`).

### FR3 — Personal Saved Places Management (My Places Screen) *(Implemented In-Memory; Visit-Status Filter Deferred)*
- Display the user's personal saved destinations.
- Allow toggling visit status, opening the edit form, or deleting a saved place (with confirmation).
- Provide navigation to **Add/Edit Place** (create mode) and **Travel Summary**.
- Filter saved destinations by visit status (All, Visited, To Visit). *(Proposed — not yet implemented)*

### FR4 — Create & Update Personal Places (Add/Edit Place Screen) *(Implemented In-Memory)*
- Provide a reusable form for both adding a new personal place and editing an existing saved place.
- Fields: Name (required), Location (required), Category (required selection), Personal Notes (optional/length-bounded), Visit Status (Visited / To Visit).
- Validate required fields and display clear inline validation messages.

### FR5 — Travel Progress & Category Summary (Travel Summary Screen)
- Display total saved destinations, visited count, and remaining (to-visit) count.
- Display a simple progress indicator (e.g., linear progress bar showing visited / total).
- Display a breakdown of saved destinations by category.

### FR6 — Offline Persistence & Sync Feedback
- Allow reading and writing personal saved places while offline using Firestore's local cache.
- Display clear feedback when changes are saved locally / pending cloud synchronization.

## 2. Non-Functional Requirements *(Proposed)*
- **NFR1 — Platform & Performance:** Target Android mobile devices; avoid custom animations and heavy dependencies to keep the app responsive and beginner-friendly.
- **NFR2 — Usability & Accessibility:** Material 3 light theme with accessible text contrast, consistent spacing, and clear loading, empty, and error states.
- **NFR3 — Maintainability:** Clear separation of concerns (Views, ViewModels, Repositories, Models) so a Flutter beginner can understand and extend the code.
- **NFR4 — Security & Privacy:** No hardcoded secrets; user-scoped Firestore security rules; no personal student IDs or credentials stored in the repository.
- **NFR5 — Academic Integrity & Version Control:** Progressive Git commits with accurate authorship and transparent AI assistance logs.

## 3. Unresolved Questions (Lecturer Confirmation Pending)
- Exact boundaries for permitted AI and friend assistance.
- Whether the proposed five-screen structure (with unified Add/Edit Place + Travel Summary) satisfies the coursework brief.
- Expected level of API / code documentation.
- Whether an additional ZIP submission is required alongside the repository/report.
