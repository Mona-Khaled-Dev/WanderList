import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// WanderList palette
class AppColors {
  AppColors._();

  static const Color ivory = Color(0xFFF2EFE2); // Plaster  -> background
  static const Color soot = Color(0xFF2D3536); //            -> primary + text
  static const Color eucalyptus = Color(0xFF98AA9D); //      -> secondary
  static const Color mist = Color(0xFFB3C9D6); //            -> surface
  static const Color mutedText = Color(0xFF5E6869); // lighter soot for hints
  static const Color error = Color(0xFFB3261E);
}

/// One theme for the whole app -> consistent UI.
class AppTheme {
  AppTheme._();

  static ThemeData get light {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.soot,
      onPrimary: AppColors.ivory,
      secondary: AppColors.eucalyptus,
      onSecondary: AppColors.soot,
      surface: AppColors.mist,
      onSurface: AppColors.soot,
      error: AppColors.error,
      onError: Colors.white,
      outline: AppColors.mutedText,
      outlineVariant: AppColors.eucalyptus,
    );

    // Team font: IBM Plex Serif for all text
    final textTheme = const TextTheme(
      headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
      titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
      titleMedium: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
      bodyMedium: TextStyle(fontSize: 16),
      bodySmall: TextStyle(fontSize: 13),
    ).apply(
      bodyColor: AppColors.soot,
      displayColor: AppColors.soot,
      fontFamily: GoogleFonts.ibmPlexSerif().fontFamily,
    );

    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.ivory, // background
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.soot,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.mist.withAlpha(110), // soft mist surface
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        labelStyle: const TextStyle(color: AppColors.mutedText),
        prefixIconColor: AppColors.soot,
        suffixIconColor: AppColors.soot,
        border: border(AppColors.eucalyptus),
        enabledBorder: border(AppColors.eucalyptus),
        focusedBorder: border(AppColors.soot, 2),
        errorBorder: border(AppColors.error),
        focusedErrorBorder: border(AppColors.error, 2),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.soot,
          foregroundColor: AppColors.ivory,
          elevation: 0,
          minimumSize: const Size.fromHeight(54),
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle:
          const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.soot,
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.mist.withAlpha(140),
        selectedColor: AppColors.eucalyptus,
        checkmarkColor: AppColors.soot,
        labelStyle: const TextStyle(color: AppColors.soot),
        iconTheme: const IconThemeData(color: AppColors.soot),
        side: BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.ivory,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}