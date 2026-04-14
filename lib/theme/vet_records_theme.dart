import 'package:flutter/material.dart';
import 'package:whisker_interview/theme/vet_records_color_scheme.dart';
import 'package:whisker_interview/theme/vet_records_text_theme.dart';

abstract final class VetRecordsTheme {
  static ThemeData light() {
    final colors = VetRecordsColorScheme.light();
    final textTheme = VetRecordsTextTheme.fromColorScheme(colors);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: colors.surface1,
      colorScheme: ColorScheme.light(
        primary: colors.primary,
        surface: colors.surface2,
        error: colors.error,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.surface3,
        foregroundColor: colors.text1,
        elevation: 0,
        centerTitle: true,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colors.surface3,
        selectedItemColor: colors.primary,
        unselectedItemColor: colors.text3,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors.surface3,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors.stroke2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors.stroke1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors.primary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: colors.surface3,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: colors.stroke1),
        ),
        margin: EdgeInsets.zero,
      ),
      extensions: [colors, textTheme],
    );
  }
}
