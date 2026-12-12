# ExploreLK

A lightweight, offline-capable Android Sri Lankan travel bucket list built with Flutter, Provider, Firebase Anonymous Authentication, and Cloud Firestore.

## Features (Latest Application — `main`)
- Offline destination catalogue (8 Sri Lankan destinations with bundled photographs) and keyword search
- Destination details with duplicate-safe saving to personal saved places
- Create, read, update, and delete personal saved places with Cloud Firestore sync, offline persistence, and pending-sync indicators
- Visited status tracking and travel progress summary
- In-app image credits dialog (see [docs/K2635839_image_credits.md](docs/K2635839_image_credits.md) for full licences and sources)

## Prerequisites
- Flutter SDK `3.50.0` (Dart `3.14.0`)
- Android SDK (API 36) & Java JDK 21

## Build & Verify
```sh
flutter pub get
flutter analyze
flutter build apk --release
```

## Coursework Deliverables (Previous Application Version: `62f81e8` / `9f2f140`)

> **Note:** The deliverables below in `submission/`, Release `v1.0.0`, and Google Drive were produced for the previous application version (`62f81e8` / `9f2f140`) prior to the `fe6df4c` code simplification on `main`.

- **Technical Report (PDF):** [submission/K2635839_ExploreLK_Report.pdf](submission/K2635839_ExploreLK_Report.pdf)
- **Technical Report (DOCX):** [submission/K2635839_ExploreLK_Report.docx](submission/K2635839_ExploreLK_Report.docx)
- **Final Presentation (PPTX):** [submission/K2635839_ExploreLK_Presentation_N.pptx](submission/K2635839_ExploreLK_Presentation_N.pptx)
- **Presentation Speaker Notes:** [submission/K2635839_Presentation_Notes.txt](submission/K2635839_Presentation_Notes.txt)
- **Demonstration Narration Script:** [submission/K2635839_Demo_Script.txt](submission/K2635839_Demo_Script.txt)
- **Image Attributions:** [submission/K2635839_11_image_attributions.md](submission/K2635839_11_image_attributions.md)
- **Submission Package (ZIP):** [submission/K2635839_ExploreLK_Submission.zip](submission/K2635839_ExploreLK_Submission.zip)

### Release `v1.0.0` & Google Drive Links (Previous Application Version)
- **Release APK (`K2635839_ExploreLK.apk`):** [GitHub Release v1.0.0](https://github.com/navod718/explorelk/releases/download/v1.0.0/K2635839_ExploreLK.apk) | [Google Drive](https://drive.google.com/file/d/1BfsPd4SxNTCGQ9JMAdfcFnTtZ8dmgvay/view?usp=sharing)
- **Demonstration Video (`K2635839_ExploreLK_Demo.mp4`):** [GitHub Release v1.0.0](https://github.com/navod718/explorelk/releases/download/v1.0.0/K2635839_ExploreLK_Demo.mp4) | [Google Drive](https://drive.google.com/file/d/1O1K-iBFPp9u2oDyIweblNq62jfvOYVmj/view?usp=sharing)
- **Final Presentation (Google Slides):** [Google Drive](https://docs.google.com/presentation/d/16aZWOBbNmKENmn0_kfmy9wTL8DjVgqoc/edit?usp=sharing&ouid=116537359816843254151&rtpof=true&sd=true)
