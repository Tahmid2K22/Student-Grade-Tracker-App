import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/subject_provider.dart';
import 'widgets/main_scaffold.dart';

void main() {
  runApp(
    // Wrap the entire app in a ChangeNotifierProvider so every widget can
    // access SubjectProvider without prop-drilling.
    ChangeNotifierProvider(
      create: (_) => SubjectProvider(),
      child: const GradeTrackerApp(),
    ),
  );
}

/// Root widget. Uses [Consumer] to listen to [SubjectProvider.themeMode]
/// so that toggling the AppBar icon rebuilds [MaterialApp] with the new theme.
class GradeTrackerApp extends StatelessWidget {
  const GradeTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SubjectProvider>(
      builder: (context, provider, _) {
        return MaterialApp(
          title: 'Grade Tracker',
          debugShowCheckedModeBanner: false,
          themeMode: provider.themeMode,
          theme: _buildLightTheme(),
          darkTheme: _buildDarkTheme(),
          home: const MainScaffold(),
        );
      },
    );
  }

  // ── Custom Light Theme ──────────────────────────────────────────────────

  ThemeData _buildLightTheme() {
    const primaryColor = Color(0xFF4F6AF5);     // vibrant indigo-blue
    const secondaryColor = Color(0xFF28B67E);   // emerald green
    const tertiaryColor = Color(0xFFEF8C2A);    // warm amber
    const errorColor = Color(0xFFE53935);       // crisp red
    const surfaceColor = Color(0xFFF5F7FF);     // soft off-white
    const onSurfaceColor = Color(0xFF1A1D2E);   // near-black

    final colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: primaryColor,
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFFDDE3FF),
      onPrimaryContainer: const Color(0xFF001560),
      secondary: secondaryColor,
      onSecondary: Colors.white,
      secondaryContainer: const Color(0xFFB7F0DA),
      onSecondaryContainer: const Color(0xFF003828),
      tertiary: tertiaryColor,
      onTertiary: Colors.white,
      tertiaryContainer: const Color(0xFFFFDDB9),
      onTertiaryContainer: const Color(0xFF4A2800),
      error: errorColor,
      onError: Colors.white,
      errorContainer: const Color(0xFFFFDAD6),
      onErrorContainer: const Color(0xFF410002),
      surface: surfaceColor,
      onSurface: onSurfaceColor,
      surfaceContainerHighest: const Color(0xFFECEFF9),
      outline: const Color(0xFFB0B8D4),
      outlineVariant: const Color(0xFFD4D9EC),
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: onSurfaceColor,
      onInverseSurface: surfaceColor,
      inversePrimary: const Color(0xFFB8C4FF),
      surfaceTint: primaryColor,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: 'Roboto',
      appBarTheme: AppBarTheme(
        backgroundColor: surfaceColor,
        surfaceTintColor: surfaceColor,
        elevation: 0,
        titleTextStyle: const TextStyle(
          color: onSurfaceColor,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surfaceColor,
        surfaceTintColor: surfaceColor,
        indicatorColor: colorScheme.primaryContainer,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        elevation: 4,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  // ── Custom Dark Theme ────────────────────────────────────────────────────

  ThemeData _buildDarkTheme() {
    const primaryColor = Color(0xFF8BA4FF);     // soft indigo
    const secondaryColor = Color(0xFF5FD9A4);   // mint green
    const tertiaryColor = Color(0xFFFFB86C);    // golden amber
    const errorColor = Color(0xFFFF6B6B);       // coral red
    const surfaceColor = Color(0xFF0F1117);     // near-black
    const onSurfaceColor = Color(0xFFE4E8FF);   // lavender white

    final colorScheme = ColorScheme(
      brightness: Brightness.dark,
      primary: primaryColor,
      onPrimary: const Color(0xFF001A72),
      primaryContainer: const Color(0xFF0032A7),
      onPrimaryContainer: const Color(0xFFDDE3FF),
      secondary: secondaryColor,
      onSecondary: const Color(0xFF00391E),
      secondaryContainer: const Color(0xFF005235),
      onSecondaryContainer: const Color(0xFFB7F0DA),
      tertiary: tertiaryColor,
      onTertiary: const Color(0xFF4A2800),
      tertiaryContainer: const Color(0xFF6A3D00),
      onTertiaryContainer: const Color(0xFFFFDDB9),
      error: errorColor,
      onError: const Color(0xFF690005),
      errorContainer: const Color(0xFF93000A),
      onErrorContainer: const Color(0xFFFFDAD6),
      surface: surfaceColor,
      onSurface: onSurfaceColor,
      surfaceContainerHighest: const Color(0xFF1E2235),
      outline: const Color(0xFF4E546E),
      outlineVariant: const Color(0xFF2C3050),
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: onSurfaceColor,
      onInverseSurface: surfaceColor,
      inversePrimary: const Color(0xFF2B4ECC),
      surfaceTint: primaryColor,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: 'Roboto',
      appBarTheme: AppBarTheme(
        backgroundColor: surfaceColor,
        surfaceTintColor: surfaceColor,
        elevation: 0,
        titleTextStyle: const TextStyle(
          color: onSurfaceColor,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surfaceColor,
        surfaceTintColor: surfaceColor,
        indicatorColor: colorScheme.primaryContainer,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        elevation: 4,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: const Color(0xFF001A72),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }
}
