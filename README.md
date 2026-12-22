# Placement Dose — Native Flutter Android App

AMOLED-dark daily placement readiness app tailored for **Dec 22, 2026 – Jun 30, 2027** (8:00 AM bus flashcards, 8:30–11:00 PM weekday deep-work checklist + timer, SQL 50 & LeetCode 75 counters, 40-item System Design & 2027 Skills tracker, and 14 Project Milestones).

## Build APK on Your Machine
```bash
flutter create . --platforms=android --project-name placement_dose
flutter pub get
flutter build apk --release
```
The signed/release APK will be generated at `build/app/outputs/flutter-apk/app-release.apk`.
