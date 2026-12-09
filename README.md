# ExploreLK

An offline-capable Sri Lankan tourism companion built with Flutter 3.50.0, Dart 3.14.0, Provider, and Firebase (Anonymous Authentication & Cloud Firestore) for **CI6330 Mobile Application Development (Coursework 2)**.

- **Student:** Navod
- **Student ID:** `2635839`
- **Project Category:** `1 — Travel/Tourism` (`36 mod 5 = 1`)
- **Final Application Commit:** `62f81e816d7d52b8a700dd2fc2a6c31291dad652`
- **GitHub Release:** [v1.0.0](https://github.com/navod718/explorelk/releases/tag/v1.0.0)

## Coursework Deliverables (GitHub)

- **Technical Report (PDF):** [docs/2635839_ExploreLK_Report.pdf](docs/2635839_ExploreLK_Report.pdf)
- **Technical Report (DOCX):** [docs/2635839_ExploreLK_Report.docx](docs/2635839_ExploreLK_Report.docx)
- **Final Presentation (PPTX):** [submission/2635839_ExploreLK_Presentation.pptx](submission/2635839_ExploreLK_Presentation.pptx)
- **Presentation Speaker Notes:** [submission/2635839_Presentation_Notes.txt](submission/2635839_Presentation_Notes.txt)
- **Demonstration Narration Script:** [submission/2635839_Demo_Script.txt](submission/2635839_Demo_Script.txt)
- **Image Attributions:** [docs/2635839_11_image_attributions.md](docs/2635839_11_image_attributions.md) ([copy in submission/](submission/2635839_11_image_attributions.md))
- **Clean ELMS Submission Package (ZIP):** [submission/2635839_ExploreLK_Submission.zip](submission/2635839_ExploreLK_Submission.zip)

## GitHub Release v1.0.0 Assets

- **Release APK (`2635839_ExploreLK.apk`):** [Download from Release v1.0.0](https://github.com/navod718/explorelk/releases/download/v1.0.0/2635839_ExploreLK.apk)
- **Demonstration Video (`2635839_ExploreLK_Demo.mp4`):** [Download from Release v1.0.0](https://github.com/navod718/explorelk/releases/download/v1.0.0/2635839_ExploreLK_Demo.mp4)

## Google Drive Links (Anyone with the link — Viewer)

- **Demonstration Video (`2635839_ExploreLK_Demo.mp4`):** https://drive.google.com/file/d/1O1K-iBFPp9u2oDyIweblNq62jfvOYVmj/view?usp=sharing
- **Release APK (`2635839_ExploreLK.apk`):** https://drive.google.com/file/d/1BfsPd4SxNTCGQ9JMAdfcFnTtZ8dmgvay/view?usp=sharing
- **Final Presentation (`2635839_ExploreLK_Presentation.pptx`):** https://docs.google.com/presentation/d/16aZWOBbNmKENmn0_kfmy9wTL8DjVgqoc/edit?usp=sharing&ouid=116537359816843254151&rtpof=true&sd=true

## Verification Summary

- **Screens:** Explore, Destination Details, My Places, Add/Edit Place, Travel Summary
- **Backend:** Firebase Anonymous Authentication + Cloud Firestore (`users/{uid}/places/{placeId}`) with owner-scoped security rules (`firestore.rules`)
- **Offline Support:** Bundled destination catalogue (`8` Sri Lankan destinations & licensed images) + Firestore local persistence cache
- **Quality Checks:** `flutter analyze` (`0` issues), `flutter test` (`11/11` passed)
