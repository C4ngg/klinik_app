import 'package:flutter/material.dart';

class ClinicColors {
  static const ink = Color(0xFF173B3D);
  static const teal = Color(0xFF247C78);
  static const muted = Color(0xFF748684);
  static const page = Color(0xFFF2F6F4);
  static const border = Color(0xFFE5ECE9);
  static const paleTeal = Color(0xFFEDF5F1);
}

class ClinicTheme {
  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: ClinicColors.teal,
      brightness: Brightness.light,
    ).copyWith(
      primary: ClinicColors.teal,
      secondary: const Color(0xFF83B7A7),
      surface: Colors.white,
      error: const Color(0xFFB94E49),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: ClinicColors.page,
      appBarTheme: const AppBarTheme(
        backgroundColor: ClinicColors.page,
        foregroundColor: ClinicColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        toolbarHeight: 72,
        titleTextStyle: TextStyle(
          color: ClinicColors.ink,
          fontSize: 19,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        iconTheme: IconThemeData(color: ClinicColors.ink),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: ClinicColors.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        labelStyle: const TextStyle(color: ClinicColors.muted),
        hintStyle: const TextStyle(color: Color(0xFFA0ADAA)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: ClinicColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: ClinicColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: ClinicColors.teal, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFD66E68)),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFD66E68), width: 1.5),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ClinicColors.teal,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, 52),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: ClinicColors.teal,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      drawerTheme: const DrawerThemeData(
        backgroundColor: ClinicColors.page,
        surfaceTintColor: Colors.transparent,
      ),
      listTileTheme: const ListTileThemeData(
        iconColor: ClinicColors.teal,
        textColor: ClinicColors.ink,
        contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 4),
      ),
      dividerTheme: const DividerThemeData(
        color: ClinicColors.border,
        thickness: 1,
        space: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: ClinicColors.ink,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: ClinicColors.teal,
      ),
    );
  }
}
