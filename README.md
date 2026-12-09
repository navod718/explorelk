# ExploreLK

A lightweight, offline-capable Android Sri Lankan travel bucket list built with Flutter, Provider, Firebase Anonymous Authentication, and Cloud Firestore.

## Features
- Offline destination catalogue (8 Sri Lankan destinations with bundled photographs) and keyword search
- Destination details with duplicate-safe saving to personal saved places
- Create, read, update, and delete personal saved places with Cloud Firestore sync and offline persistence
- Visited status tracking and travel progress summary
- In-app image credits dialog (see `docs/2635839_11_image_attributions.md` for full licences and sources)

## Prerequisites
- Flutter SDK `3.50.0` (Dart `3.14.0`)
- Android SDK (API 36) & Java JDK 21

## Build & Verify
```sh
flutter pub get
flutter analyze
flutter build apk --release
```
