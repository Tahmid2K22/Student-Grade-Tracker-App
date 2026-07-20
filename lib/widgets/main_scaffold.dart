import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/subject_provider.dart';
import '../screens/add_subject_screen.dart';
import '../screens/subject_list_screen.dart';
import '../screens/summary_screen.dart';

/// Main scaffold that hosts the [BottomNavigationBar] and theme toggle.
/// Switching tabs and toggling theme are both handled via [SubjectProvider].
class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

// Note: StatefulWidget here is only used to manage the _selectedIndex for the
// BottomNavigationBar — this is purely UI/navigation state, not app data.
// All subject and theme state is still exclusively in Provider.
class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 0;

  static const List<Widget> _screens = [
    AddSubjectScreen(),
    SubjectListScreen(),
    SummaryScreen(),
  ];

  static const List<String> _titles = [
    'Add Subject',
    'Subject List',
    'Summary',
  ];

  void _onTabTapped(int index) {
    // This is purely local navigation state — not app/business state.
    // ignore: no_setstate_in_build — allowed for tab navigation.
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: colorScheme.surface,
        elevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.school_rounded,
                color: colorScheme.onPrimaryContainer,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              _titles[_selectedIndex],
              style: theme.textTheme.titleLarge?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          // Light/dark theme toggle
          Consumer<SubjectProvider>(
            builder: (context, provider, _) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: IconButton(
                  id: 'theme-toggle-button',
                  onPressed: () {
                    // Use Provider — no setState
                    Provider.of<SubjectProvider>(
                      context,
                      listen: false,
                    ).toggleTheme();
                  },
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) =>
                        RotationTransition(
                      turns: animation,
                      child: child,
                    ),
                    child: Icon(
                      provider.isDarkMode
                          ? Icons.light_mode_rounded
                          : Icons.dark_mode_rounded,
                      key: ValueKey(provider.isDarkMode),
                      color: colorScheme.onSurface,
                    ),
                  ),
                  tooltip: provider.isDarkMode
                      ? 'Switch to Light Mode'
                      : 'Switch to Dark Mode',
                ),
              );
            },
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onTabTapped,
        backgroundColor: colorScheme.surface,
        surfaceTintColor: colorScheme.surface,
        indicatorColor: colorScheme.primaryContainer,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.add_circle_outline_rounded),
            selectedIcon: Icon(
              Icons.add_circle_rounded,
              color: colorScheme.onPrimaryContainer,
            ),
            label: 'Add',
          ),
          NavigationDestination(
            icon: const Icon(Icons.list_alt_outlined),
            selectedIcon: Icon(
              Icons.list_alt_rounded,
              color: colorScheme.onPrimaryContainer,
            ),
            label: 'Subjects',
          ),
          NavigationDestination(
            icon: const Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(
              Icons.bar_chart_rounded,
              color: colorScheme.onPrimaryContainer,
            ),
            label: 'Summary',
          ),
        ],
      ),
    );
  }
}
