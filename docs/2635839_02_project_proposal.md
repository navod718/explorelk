# 02 — Project Proposal (Working Notes)

> **Status:** Refined working proposal for student review (proposed features are **not yet implemented**; not final assessed report content).

## 1. Completed Baseline vs. Proposed Scope
- **Completed (Initialization Stage):**
  - Private GitHub repository created (`22a5b36 — Initial commit`).
  - Initial planning and log documentation recorded (`ae0ddc9 — docs: record initial project planning and setup`).
  - Flutter starter project (`explorelk`) initialized and verified on Android `emulator-5554` (`05119b0 — chore: initialize Flutter project`).
- **Proposed (Not Yet Implemented):**
  - All ExploreLK tourism features, UI screens, Provider state management, and Firebase integration.

## 2. Selected Concept *(Retrospective)*
- **Application:** **ExploreLK**
- **Domain:** Travel / Tourism (CI6330 coursework)
- **Purpose:** A simple, beginner-friendly offline Sri Lankan tourism companion that lets users browse Sri Lankan destinations, save places to a personal list, record travel notes, and track visited places.

## 3. Refined Five-Screen Structure *(Proposed)*
To clearly satisfy the "at least five independent functional screens (excluding login/registration)" requirement, the separate Edit Place screen was merged into a reusable **Add/Edit Place** screen and replaced by **Travel Summary**:

1. **Explore** *(Main Tab 1)* — Browse the Sri Lankan destination catalogue, search by keyword, filter by category, and open destination details.
2. **My Places** *(Main Tab 2)* — View personal saved destinations, filter by visit status (All / Visited / To Visit), add/edit/delete personal places, and open Travel Summary.
3. **Destination Details** *(Secondary Screen 3)* — View destination image, name, location, category, and description; save a catalogue destination to My Places.
4. **Add/Edit Place** *(Secondary Screen 4)* — Reusable validated form to create a new personal place or edit an existing one (name, location, category, notes, visit status).
5. **Travel Summary** *(Secondary Screen 5)* — View total saved destinations, visited count, remaining count, a simple progress indicator, and a category breakdown.

### Evaluation of the Five-Screen Structure
- **Strengths:** Each screen has a distinct responsibility; combining Add and Edit avoids duplicate form code while **Travel Summary** adds genuine tourism value (progress tracking) rather than an artificial screen.
- **Weaknesses / Risks to Review:**
  - Lecturer confirmation is still pending on whether a combined Add/Edit screen + Travel Summary satisfies the brief's five-screen rule.
  - Because **Destination Details** is read-only for catalogue items, saving a place from Details should give clear feedback (e.g., snackbar or "Saved" state) so users are not confused about where it went.

## 4. Proposed Tech Stack *(Proposed — Not Yet Implemented)*
- **Framework:** Flutter (`3.50.0` stable) & Dart (`3.14.0`), Material 3 light theme.
- **Architecture:** Lightweight MVVM with `Provider` (`ChangeNotifier`) and a Repository layer.
- **Backend & Offline Storage:** Firebase Cloud Firestore (with built-in offline persistence) + Firebase Anonymous Authentication (subject to connectivity evaluation).
- **Target Platform:** Android (`emulator-5554` / API 37).
