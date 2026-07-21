import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/subject_provider.dart';

/// Screen 3 — Summary
/// Displays total subjects, average mark, and overall grade.
/// Updates live because it uses [Consumer] from Provider.
class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  Color _gradeColor(String grade, ColorScheme cs) {
    switch (grade) {
      case 'A':
        return cs.primary;
      case 'B':
        return cs.secondary;
      case 'C':
        return cs.tertiary;
      default:
        return cs.error;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Consumer<SubjectProvider>(
          builder: (context, provider, _) {
            final subjects = provider.subjects;
            final avg = provider.averageMark;
            final overall = provider.overallGrade;
            final gradeColor = _gradeColor(overall, colorScheme);

            // Use .map() to build grade distribution counts
            final gradeMap = <String, int>{'A': 0, 'B': 0, 'C': 0, 'F': 0};
            subjects.map((s) => s.grade).forEach((g) {
              gradeMap[g] = (gradeMap[g] ?? 0) + 1;
            });

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  // ── Overall grade hero card ───────────────────────────────
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [gradeColor, gradeColor.withValues(alpha: 0.7)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: gradeColor.withValues(alpha: 0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Overall Grade',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: colorScheme.onPrimary.withValues(alpha: 0.85),
                          ),
                        ),
                        const SizedBox(height: 12),
                        subjects.isEmpty
                            ? Text(
                                '—',
                                style: theme.textTheme.displayLarge?.copyWith(
                                  color: colorScheme.onPrimary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 96,
                                ),
                              )
                            : Text(
                                overall,
                                style: theme.textTheme.displayLarge?.copyWith(
                                  color: colorScheme.onPrimary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 96,
                                ),
                              ),
                        if (subjects.isNotEmpty)
                          Text(
                            'Average: ${avg.toStringAsFixed(1)} / 100',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: colorScheme.onPrimary.withValues(alpha: 0.9),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        if (subjects.isEmpty)
                          Text(
                            'No subjects added yet',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onPrimary.withValues(alpha: 0.7),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // ── Stats row ─────────────────────────────────────────────
                  Row(
                    children: [
                      Expanded(
                        child: _InfoCard(
                          label: 'Total Subjects',
                          value: '${provider.totalSubjects}',
                          icon: Icons.subject_rounded,
                          colorScheme: colorScheme,
                          theme: theme,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _InfoCard(
                          label: 'Passing',
                          value: '${provider.passingSubjects.length}',
                          icon: Icons.check_circle_rounded,
                          colorScheme: colorScheme,
                          theme: theme,
                          accent: colorScheme.secondary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _InfoCard(
                          label: 'Failing',
                          value: '${provider.failingSubjects.length}',
                          icon: Icons.cancel_rounded,
                          colorScheme: colorScheme,
                          theme: theme,
                          accent: colorScheme.error,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // ── Grade distribution ────────────────────────────────────
                  Text(
                    'Grade Distribution',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colorScheme.onSurface,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...['A', 'B', 'C', 'F'].map((grade) {
                    final count = gradeMap[grade] ?? 0;
                    final total = provider.totalSubjects;
                    final fraction = total == 0 ? 0.0 : count / total;
                    final barColor = _gradeColor(grade, colorScheme);
                    return _GradeBar(
                      grade: grade,
                      count: count,
                      fraction: fraction,
                      color: barColor,
                      theme: theme,
                      colorScheme: colorScheme,
                    );
                  }),
                  const SizedBox(height: 24),

                  // ── Subject breakdown ─────────────────────────────────────
                  if (subjects.isNotEmpty) ...[
                    Text(
                      'Subject Breakdown',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...subjects.map(
                      (s) => Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: colorScheme.outlineVariant),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                s.name,
                                style: theme.textTheme.bodyLarge?.copyWith(
                                  color: colorScheme.onSurface,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Text(
                              '${s.mark}',
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: colorScheme.onSurface,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: _gradeColor(s.grade, colorScheme)
                                    .withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                s.grade,
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: _gradeColor(s.grade, colorScheme),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.colorScheme,
    required this.theme,
    this.accent,
  });

  final String label;
  final String value;
  final IconData icon;
  final ColorScheme colorScheme;
  final ThemeData theme;
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    final color = accent ?? colorScheme.primary;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 6),
          Text(
            value,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.6),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _GradeBar extends StatelessWidget {
  const _GradeBar({
    required this.grade,
    required this.count,
    required this.fraction,
    required this.color,
    required this.theme,
    required this.colorScheme,
  });

  final String grade;
  final int count;
  final double fraction;
  final Color color;
  final ThemeData theme;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              grade,
              style: theme.textTheme.labelLarge?.copyWith(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: fraction,
                minHeight: 10,
                backgroundColor: colorScheme.outlineVariant,
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 24,
            child: Text(
              '$count',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
