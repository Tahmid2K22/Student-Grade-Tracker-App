/// Represents a subject with a name and mark.
///
/// The [_mark] field is private and exposed via a getter.
/// The [grade] getter computes the letter grade based on the mark.
class Subject {
  final String name;
  final int _mark;

  Subject({required this.name, required int mark})
      : assert(mark >= 0 && mark <= 100, 'Mark must be between 0 and 100'),
        _mark = mark;

  /// Public getter for the private [_mark] field.
  int get mark => _mark;

  /// Returns the letter grade based on [_mark].
  /// A: ≥ 80, B: ≥ 65, C: ≥ 50, F: < 50
  String get grade {
    if (_mark >= 80) return 'A';
    if (_mark >= 65) return 'B';
    if (_mark >= 50) return 'C';
    return 'F';
  }

  /// Returns true if the subject is passed (mark ≥ 50).
  bool get isPassing => _mark >= 50;

  @override
  String toString() => 'Subject(name: $name, mark: $_mark, grade: $grade)';
}
