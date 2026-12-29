import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final baseText = ThemeData.light().textTheme;
    final interBody = GoogleFonts.interTextTheme(baseText).apply(
      bodyColor: AppColors.textPrimary,
      displayColor: AppColors.textPrimary,
    );

    final headingStyle = GoogleFonts.plusJakartaSans(
      color: AppColors.textPrimary,
      letterSpacing: -0.02,
    );

    final textTheme = interBody.copyWith(
      displayLarge: headingStyle.copyWith(
        fontSize: 42,
        fontWeight: FontWeight.w700,
        height: 1.15,
        letterSpacing: -1.0,
      ),
      displayMedium: headingStyle.copyWith(
        fontSize: 34,
        fontWeight: FontWeight.w700,
        height: 1.2,
        letterSpacing: -0.7,
      ),
      displaySmall: headingStyle.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        height: 1.25,
        letterSpacing: -0.5,
      ),
      headlineLarge: headingStyle.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        height: 1.28,
        letterSpacing: -0.4,
      ),
      headlineMedium: headingStyle.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        height: 1.32,
        letterSpacing: -0.25,
      ),
      headlineSmall: headingStyle.copyWith(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        height: 1.35,
      ),
      titleLarge: headingStyle.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.35,
      ),
      titleMedium: interBody.titleMedium?.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
      titleSmall: interBody.titleSmall?.copyWith(
        fontSize: 13.5,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
      bodyLarge: interBody.bodyLarge?.copyWith(
        fontSize: 16,
        height: 1.65,
        color: AppColors.textSecondary,
      ),
      bodyMedium: interBody.bodyMedium?.copyWith(
        fontSize: 14.5,
        height: 1.6,
        color: AppColors.textSecondary,
      ),
      bodySmall: interBody.bodySmall?.copyWith(
        fontSize: 13,
        height: 1.5,
        color: AppColors.textMuted,
      ),
      labelLarge: interBody.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
      labelMedium: interBody.labelMedium?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: AppColors.textSecondary,
      ),
      labelSmall: interBody.labelSmall?.copyWith(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: AppColors.textMuted,
      ),
    );

    final colorScheme = const ColorScheme.light(
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.secondary,
      onSecondary: Colors.white,
      surface: AppColors.bgCard,
      onSurface: AppColors.textPrimary,
      outline: AppColors.borderStrong,
      outlineVariant: AppColors.borderSubtle,
      error: AppColors.critical,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.bgPrimary,
      colorScheme: colorScheme,
      textTheme: textTheme,
      cardTheme: CardThemeData(
        color: AppColors.bgCard,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: AppColors.borderSubtle),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.borderSubtle,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.bgCard,
        hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14),
        prefixIconColor: AppColors.textMuted,
        suffixIconColor: AppColors.textMuted,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.borderSubtle),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.4),
        ),
      ),
    );
  }
}
