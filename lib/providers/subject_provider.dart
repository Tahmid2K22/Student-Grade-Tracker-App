import 'package:flutter/material.dart';
import '../models/subject.dart';

/// Manages the list of subjects and theme mode using [ChangeNotifier].
/// All state changes are done here — no setState anywhere in the app.
class SubjectProvider extends ChangeNotifier {
  final List<Subject> _subjects = [];
  ThemeMode _themeMode = ThemeMode.light;

  // ── Subjects ──────────────────────────────────────────────────────────────

  /// Unmodifiable view of all subjects.
  List<Subject> get subjects => List.unmodifiable(_subjects);

  /// Adds a new [Subject] and notifies listeners.
  void addSubject(Subject subject) {
    _subjects.add(subject);
    notifyListeners();
  }

  /// Removes the subject at [index] and notifies listeners.
  void removeSubject(int index) {
    _subjects.removeAt(index);
    notifyListeners();
  }

  /// Removes a subject by reference and notifies listeners.
  void removeSubjectByRef(Subject subject) {
    _subjects.remove(subject);
    notifyListeners();
  }

  // ── Derived / computed getters ────────────────────────────────────────────

  /// Total number of subjects.
  int get totalSubjects => _subjects.length;

  /// Average mark across all subjects. Returns 0 if no subjects.
  double get averageMark {
    if (_subjects.isEmpty) return 0.0;
    // Using .map() to extract marks then computing the average
    final total = _subjects.map((s) => s.mark).fold(0, (a, b) => a + b);
    return total / _subjects.length;
  }

  /// List of subjects where the student passed (mark ≥ 50).
  /// Uses .where() as required by the assignment.
  List<Subject> get passingSubjects =>
      _subjects.where((s) => s.isPassing).toList();

  /// List of subjects where the student failed (mark < 50).
  List<Subject> get failingSubjects =>
      _subjects.where((s) => !s.isPassing).toList();

  /// Overall grade based on [averageMark].
  String get overallGrade {
    final avg = averageMark;
    if (avg >= 80) return 'A';
    if (avg >= 65) return 'B';
    if (avg >= 50) return 'C';
    return 'F';
  }

  // ── Theme ─────────────────────────────────────────────────────────────────

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  /// Toggles between light and dark theme and notifies listeners.
  void toggleTheme() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}
