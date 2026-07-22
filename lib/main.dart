import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/subject_provider.dart';
import 'widgets/main_scaffold.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => SubjectProvider(),
      child: const GradeTrackerApp(),
    ),
  );
}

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

  ThemeData _buildLightTheme() {
    const primaryColor = Color(0xFF4F6AF5);
    const secondaryColor = Color(0xFF28B67E);
    const tertiaryColor = Color(0xFFEF8C2A);
    const errorColor = Color(0xFFE53935);
    const surfaceColor = Color(0xFFF5F7FF);
    const onSurfaceColor = Color(0xFF1A1D2E);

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

  ThemeData _buildDarkTheme() {
    const primaryColor = Color(0xFF8BA4FF);
    const secondaryColor = Color(0xFF5FD9A4);
    const tertiaryColor = Color(0xFFFFB86C);
    const errorColor = Color(0xFFFF6B6B);
    const surfaceColor = Color(0xFF0F1117);
    const onSurfaceColor = Color(0xFFE4E8FF);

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
