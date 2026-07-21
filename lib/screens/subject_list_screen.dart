import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/subject_provider.dart';
import '../models/subject.dart';

/// Screen 2 — Subject List
/// Shows all subjects in a [ListView.builder] with swipe-to-delete
/// via [Dismissible]. All data comes from [SubjectProvider].
class SubjectListScreen extends StatelessWidget {
  const SubjectListScreen({super.key});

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

            if (subjects.isEmpty) {
              return _EmptyState(colorScheme: colorScheme, theme: theme);
            }

            return Column(
              children: [
                // Stats bar
                Container(
                  margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatChip(
                        label: 'Total',
                        value: '${provider.totalSubjects}',
                        icon: Icons.list_alt_rounded,
                        colorScheme: colorScheme,
                        theme: theme,
                      ),
                      Container(
                        width: 1,
                        height: 36,
                        color: colorScheme.onPrimaryContainer.withValues(alpha: 0.2),
                      ),
                      _StatChip(
                        label: 'Passing',
                        value: '${provider.passingSubjects.length}',
                        icon: Icons.check_circle_outline_rounded,
                        colorScheme: colorScheme,
                        theme: theme,
                      ),
                      Container(
                        width: 1,
                        height: 36,
                        color: colorScheme.onPrimaryContainer.withValues(alpha: 0.2),
                      ),
                      _StatChip(
                        label: 'Failing',
                        value: '${provider.failingSubjects.length}',
                        icon: Icons.cancel_outlined,
                        colorScheme: colorScheme,
                        theme: theme,
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                  child: Row(
                    children: [
                      Icon(
                        Icons.swipe_left_alt_rounded,
                        size: 14,
                        color: colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Swipe left to delete',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurface.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    itemCount: subjects.length,
                    itemBuilder: (context, index) {
                      final subject = subjects[index];
                      return _SubjectTile(
                        key: ValueKey('${subject.name}-${subject.mark}'),
                        subject: subject,
                        gradeColor: _gradeColor(subject.grade, colorScheme),
                        onDismissed: () {
                          // Use Provider — no setState
                          Provider.of<SubjectProvider>(
                            context,
                            listen: false,
                          ).removeSubjectByRef(subject);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${subject.name} removed'),
                              backgroundColor: colorScheme.error,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          );
                        },
                        theme: theme,
                        colorScheme: colorScheme,
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _SubjectTile extends StatelessWidget {
  const _SubjectTile({
    super.key,
    required this.subject,
    required this.gradeColor,
    required this.onDismissed,
    required this.theme,
    required this.colorScheme,
  });

  final Subject subject;
  final Color gradeColor;
  final VoidCallback onDismissed;
  final ThemeData theme;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey('dismissible-${subject.name}-${subject.mark}'),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDismissed(),
      background: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: colorScheme.error,
          borderRadius: BorderRadius.circular(16),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.delete_sweep_rounded,
              color: colorScheme.onError,
              size: 28,
            ),
            Text(
              'Delete',
              style: theme.textTheme.labelSmall?.copyWith(
                color: colorScheme.onError,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colorScheme.outlineVariant),
          boxShadow: [
            BoxShadow(
              color: colorScheme.shadow.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          leading: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: gradeColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(
              subject.grade,
              style: theme.textTheme.titleLarge?.copyWith(
                color: gradeColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          title: Text(
            subject.name,
            style: theme.textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w600,
            ),
          ),
          subtitle: Text(
            subject.isPassing ? 'Passing' : 'Failing',
            style: theme.textTheme.bodySmall?.copyWith(
              color: subject.isPassing ? colorScheme.secondary : colorScheme.error,
              fontWeight: FontWeight.w500,
            ),
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${subject.mark}',
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: gradeColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '/ 100',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({
    required this.label,
    required this.value,
    required this.icon,
    required this.colorScheme,
    required this.theme,
  });

  final String label;
  final String value;
  final IconData icon;
  final ColorScheme colorScheme;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: colorScheme.onPrimaryContainer, size: 18),
        const SizedBox(height: 4),
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            color: colorScheme.onPrimaryContainer,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onPrimaryContainer.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.colorScheme,
    required this.theme,
  });

  final ColorScheme colorScheme;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.school_outlined,
              size: 64,
              color: colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No Subjects Yet',
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Go to the Add Subject tab to get started',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}
