import 'package:material_ui/material_ui.dart';

enum AppThemeOption { system, light, dark, fogNight }

abstract final class AppTheme {
  static const Color forestGreen = Color(0xFF1B5E20);
  static const Color amberWarning = Color(0xFFF57C00);
  static const Color signalRed = Color(0xFFC62828);
  static const Color fogSurface = Color(0xFF121614);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: forestGreen,
          secondary: amberWarning,
          error: signalRed,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F7F4),
        cardTheme: const CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(18)),
          ),
        ),
      );

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4CAF50),
          secondary: const Color(0xFFFFB74D),
          error: const Color(0xFFEF5350),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF101512),
        cardTheme: const CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(18)),
          ),
        ),
      );

  static ThemeData get fogNight => ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFFC107),
          onPrimary: Color(0xFF121614),
          secondary: Color(0xFFFF9800),
          onSecondary: Color(0xFF121614),
          error: Color(0xFFFF5252),
          surface: fogSurface,
          onSurface: Color(0xFFF5F5DC),
          surfaceContainerHighest: Color(0xFF1C231F),
        ),
        scaffoldBackgroundColor: fogSurface,
        cardTheme: const CardThemeData(
          elevation: 0,
          color: Color(0xFF1A211D),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(18)),
          ),
        ),
      );
}
