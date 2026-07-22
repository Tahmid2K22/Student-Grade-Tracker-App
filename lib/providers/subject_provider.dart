import 'package:flutter/material.dart';
import '../models/subject.dart';

class SubjectProvider extends ChangeNotifier {
  final List<Subject> _subjects = [];
  ThemeMode _themeMode = ThemeMode.light;

  List<Subject> get subjects => List.unmodifiable(_subjects);

  void addSubject(Subject subject) {
    _subjects.add(subject);
    notifyListeners();
  }

  void removeSubject(int index) {
    _subjects.removeAt(index);
    notifyListeners();
  }

  void removeSubjectByRef(Subject subject) {
    _subjects.remove(subject);
    notifyListeners();
  }

  int get totalSubjects => _subjects.length;

  double get averageMark {
    if (_subjects.isEmpty) return 0.0;
    final total = _subjects.map((s) => s.mark).fold(0, (a, b) => a + b);
    return total / _subjects.length;
  }

  List<Subject> get passingSubjects =>
      _subjects.where((s) => s.isPassing).toList();

  List<Subject> get failingSubjects =>
      _subjects.where((s) => !s.isPassing).toList();

  String get overallGrade {
    final avg = averageMark;
    if (avg >= 80) return 'A';
    if (avg >= 65) return 'B';
    if (avg >= 50) return 'C';
    return 'F';
  }

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  void toggleTheme() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}
