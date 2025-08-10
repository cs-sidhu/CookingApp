
# Cooking App — “I’m COOKED, Let’s COOK!”

A Flutter mobile app that helps you discover recipes, search & filter by ingredients, favorite what you love, and share your own cooking creations with photos and descriptions.

> Originally developed as a group project for Programming Handheld Systems (CMSC436 at University of Maryland).

## 🎬 Demo Video of the App
**YouTube Video Link:** https://youtu.be/8AdTZF87OqE

---

## ✨ Features
- Recipe list with detail pages
- Search and filter by ingredients
- Favorites
- Create & upload your own creations (photo + description)
- Achievements/badges (prototype)
- Basic user preferences (e.g., ratings/user info)
- Android/iOS permission handling for photo library/camera

---

## 🧰 Languages/ Frameworks
- Flutter (Dart) — Android & iOS
- State management & UI with Flutter widgets
- Platform permissions + image selection (configured in Android/iOS project files)

---

## 👤 My Contributions (by @cs-sidhu)

- Creations module: Implemented the upload pipeline (image + description) and integrated new posts into My Creations tab in real time. Added input validation and user feedback (e.g., SnackBar) so the flow is demo-ready.
- View ↔ model integration: Wired data flow between `upload_creations_view.dart` and `creations_view.dart` and the creations model (`recipes_model_api.dart`), ensuring state updates correctly after posting.
- Media handling: Enabled device photo selection and rendering, supporting both `AssetImage` (seed data) and `FileImage` (user uploads) with graceful fallbacks.
- UI/UX polish for Creations: Fixed the horizontal card layout, tightened navigation between upload and creation posts for a smooth demo experience.
- Visibility & model updates: Added public/private flags and a rating field; extended the creations data model and mapping helpers used by the Creations screens.
- Platform enablement for photos: Configured Android and iOS permissions and project settings (`AndroidManifest.xml`, `Info.plist`, Podfiles, `pubspec.yaml`) so camera/gallery access works end-to-end.
- Docs & deliverables: Contributed heavily to Milestone 1/2/3 and the Final Report; organized demo assets and write-ups.

---

## 🧪 Nice-to-haves (future work)

- Dorm Cook-Offs (themed challenges): Limited-ingredient contests where users post creations, vote on entries, and earn badges/leaderboard spots.
- Achievements 2.0: Milestone rewards for cooking streaks, exploring diverse cuisines, and receiving high community ratings.
- Community Recipes: User-submitted recipes with images, ratings, and tags to build a searchable, curated recipe base.

---

Credits/ Contributors (alphabetical):
@arsemateg · @Lloyd321 · @madmasu · @SoominJoh0330 · @cs-sidhu

**Contact Email:** ssidhu@terpmail.umd.edu
