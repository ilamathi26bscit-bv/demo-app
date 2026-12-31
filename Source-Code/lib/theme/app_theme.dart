import 'package:material_ui/material_ui.dart';

abstract final class FeeoraColors {
  static const Color primary = Color(0xFF1565C0);
  static const Color primaryBright = Color(0xFF2563EB);
  static const Color primaryDark = Color(0xFF0D47A1);
  static const Color navy = Color(0xFF0B2545);
  static const Color sky = Color(0xFF3B82F6);
  static const Color surfaceTint = Color(0xFFE8F1FD);
  static const Color scaffoldLight = Color(0xFFF3F7FD);
  static const Color scaffoldDark = Color(0xFF0A1628);
  static const Color surfaceDark = Color(0xFF11223B);
  static const Color cardBorderLight = Color(0xFFDCE6F5);
  static const Color cardBorderDark = Color(0xFF223859);
  static const Color textMutedLight = Color(0xFF5A6E8C);
  static const Color textMutedDark = Color(0xFF9DB2CE);
  static const Color success = Color(0xFF15803D);
  static const Color successSoft = Color(0xFFDCFCE7);
  static const Color warning = Color(0xFFB45309);
  static const Color warningSoft = Color(0xFFFEF3C7);
}

abstract final class AppTheme {
  static const Color seed = FeeoraColors.primary;

  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
      primary: FeeoraColors.primary,
      onPrimary: Colors.white,
      secondary: FeeoraColors.primaryBright,
      onSecondary: Colors.white,
      surface: Colors.white,
      onSurface: FeeoraColors.navy,
      onSurfaceVariant: FeeoraColors.textMutedLight,
      outlineVariant: FeeoraColors.cardBorderLight,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: FeeoraColors.scaffoldLight,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: FeeoraColors.navy,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: FeeoraColors.navy,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: const CardThemeData(
        color: Colors.white,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          side: BorderSide(color: FeeoraColors.cardBorderLight),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        elevation: 0,
        height: 70,
        indicatorColor: FeeoraColors.surfaceTint,
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected
                ? FeeoraColors.primary
                : FeeoraColors.textMutedLight,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 24,
            color: isSelected
                ? FeeoraColors.primary
                : FeeoraColors.textMutedLight,
          );
        }),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: FeeoraColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  static ThemeData get dark {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.dark,
      primary: const Color(0xFF60A5FA),
      onPrimary: FeeoraColors.navy,
      secondary: const Color(0xFF3B82F6),
      surface: FeeoraColors.surfaceDark,
      onSurface: Colors.white,
      onSurfaceVariant: FeeoraColors.textMutedDark,
      outlineVariant: FeeoraColors.cardBorderDark,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: FeeoraColors.scaffoldDark,
      appBarTheme: const AppBarTheme(
        backgroundColor: FeeoraColors.surfaceDark,
        foregroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
      ),
      cardTheme: const CardThemeData(
        color: FeeoraColors.surfaceDark,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          side: BorderSide(color: FeeoraColors.cardBorderDark),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: FeeoraColors.surfaceDark,
        elevation: 0,
        height: 70,
        indicatorColor: const Color(0xFF1E3A5F),
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected
                ? const Color(0xFF93C5FD)
                : FeeoraColors.textMutedDark,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 24,
            color: isSelected
                ? const Color(0xFF93C5FD)
                : FeeoraColors.textMutedDark,
          );
        }),
      ),
    );
  }
}
