# Grade Tracker

A Flutter app for tracking subjects, marks, and grades.

## Features

- Add subjects with name and mark (0-100)
- Subject list with swipe-to-delete
- Summary with average mark and grade distribution
- Light and dark theme support
- State managed with Provider

## Grading Scale

| Grade | Mark |
|-------|------|
| A | >= 80 |
| B | >= 65 |
| C | >= 50 |
| F | < 50 |

## How to Run

Prerequisites: Flutter SDK >= 3.10

```bash
git clone https://github.com/TAHMID2K22/grade_tracker.git
cd grade_tracker
flutter pub get
flutter run
```

## Project Structure

```
lib/
├── main.dart
├── models/subject.dart
├── providers/subject_provider.dart
├── screens/
│   ├── add_subject_screen.dart
│   ├── subject_list_screen.dart
│   └── summary_screen.dart
└── widgets/main_scaffold.dart
```
