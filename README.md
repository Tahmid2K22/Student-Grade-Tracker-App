# 📚 Grade Tracker

A Flutter app that lets students track their subjects, marks, and grades in one place.

---

## ✨ Features

| Feature | Details |
|---|---|
| **Add Subjects** | Enter a subject name and mark (0–100) with full validation |
| **Subject List** | See all subjects in a scrollable list; swipe left to delete |
| **Summary** | View total subjects, average mark, overall grade, and grade distribution — live |
| **Light / Dark Theme** | Toggle between a custom light and dark theme via the AppBar |
| **Provider State** | All state is managed with `Provider` — zero `setState` for app data |

---

## 🎯 Grading Scale

| Grade | Mark |
|---|---|
| **A** | >= 80 |
| **B** | >= 65 |
| **C** | >= 50 |
| **F** | < 50 |

---

## 🚀 How to Run

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) >= 3.10
- A connected device or emulator (Android, iOS, or Desktop)

### Steps

```bash
# 1. Clone the repository
git clone https://github.com/<your-username>/grade_tracker.git
cd grade_tracker

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

To run on a specific device:

```bash
flutter run -d chrome      # web
flutter run -d windows     # windows desktop
flutter run -d <device-id> # any connected device
```

---

## 🏗️ Project Structure

```
lib/
├── main.dart                     # App entry, MaterialApp, custom themes
├── models/
│   └── subject.dart              # Subject class (private mark, grade getter)
├── providers/
│   └── subject_provider.dart     # ChangeNotifier -- all app state
├── screens/
│   ├── add_subject_screen.dart   # Form with validation
│   ├── subject_list_screen.dart  # ListView.builder + Dismissible
│   └── summary_screen.dart       # Live stats & grade distribution
└── widgets/
    └── main_scaffold.dart        # BottomNavigationBar + AppBar theme toggle
```

---

## 🛠️ Tech Stack

- **Flutter** (Material 3)
- **Provider** -- state management
- **Dart** -- language

---

## 📋 Assignment Checklist

- [x] `Subject` class with private `_mark` field and `grade` getter
- [x] `.map()` and `.where()` used (grade distribution & passing/failing filters)
- [x] Form validates empty name and out-of-range mark
- [x] `Dismissible` swipe-to-delete in Subject List
- [x] Both themes use custom `ThemeData` -- all colors from `Theme.of(context)`
- [x] Zero `setState` calls for app/business state
- [x] GitHub repo with 3+ meaningful commits and README
