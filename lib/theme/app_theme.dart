import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ---------------------------------------------------------------------------
/// GuardianX Design Tokens
/// Every value here is taken directly from the GuardianX design brief so the
/// whole app stays visually consistent. Nothing is hard-coded in screens —
/// always pull color / radius / shadow / text style from AppTheme.
/// ---------------------------------------------------------------------------
class AppColors {
  AppColors._();

  static const Color background = Color(0xFFF8FAFC); // Soft White
  static const Color primary = Color(0xFF3B82F6); // Sky Blue
  static const Color secondary = Color(0xFF06B6D4); // Cyan
  static const Color accent = Color(0xFFEF4444); // Coral Red — SOS only
  static const Color success = Color(0xFF10B981); // Emerald Green
  static const Color warning = Color(0xFFF59E0B); // Amber
  static const Color textPrimary = Color(0xFF1F2937); // Charcoal
  static const Color textSecondary = Color(0xFF64748B); // Slate Gray
  static const Color borderColor = Color(0xFFDBEAFE); // Light Blue

  // Glassmorphism
  static const Color glassFill = Color(0xB8FFFFFF); // rgba(255,255,255,0.72)
  static const Color glassBorder = Color(0x73FFFFFF); // rgba(255,255,255,0.45)

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, secondary],
  );

  static const LinearGradient sosGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF6B6B), accent],
  );
}

class AppRadius {
  AppRadius._();
  static const double card = 20;
  static const double pill = 20;
  static const double sheet = 28;
}

class AppShadows {
  AppShadows._();

  static List<BoxShadow> floating = [
    BoxShadow(
      color: AppColors.primary.withOpacity(0.12),
      blurRadius: 30,
      offset: const Offset(0, 10),
    ),
  ];

  static List<BoxShadow> sos = [
    BoxShadow(
      color: AppColors.accent.withOpacity(0.45),
      blurRadius: 40,
      spreadRadius: 4,
      offset: const Offset(0, 12),
    ),
  ];

  static List<BoxShadow> soft = [
    BoxShadow(
      color: Colors.black.withOpacity(0.05),
      blurRadius: 16,
      offset: const Offset(0, 6),
    ),
  ];
}

class AppText {
  AppText._();

  static TextStyle _base = GoogleFonts.poppins(color: AppColors.textPrimary);

  static TextStyle h1 = _base.copyWith(fontSize: 28, fontWeight: FontWeight.w600);
  static TextStyle h2 = _base.copyWith(fontSize: 22, fontWeight: FontWeight.w600);
  static TextStyle h3 = _base.copyWith(fontSize: 18, fontWeight: FontWeight.w600);
  static TextStyle body = _base.copyWith(fontSize: 14, fontWeight: FontWeight.w500);
  static TextStyle bodySmall = _base.copyWith(
    fontSize: 12.5,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );
  static TextStyle caption = _base.copyWith(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );
  static TextStyle button = _base.copyWith(fontSize: 15, fontWeight: FontWeight.w600);
}

class AppTheme {
  AppTheme._();

  static ThemeData light = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    fontFamily: GoogleFonts.poppins().fontFamily,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      error: AppColors.accent,
      surface: AppColors.background,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      foregroundColor: AppColors.textPrimary,
      centerTitle: false,
    ),
    textTheme: GoogleFonts.poppinsTextTheme(),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
        textStyle: AppText.button,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white.withOpacity(0.6),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.primary, width: 1.6),
      ),
      hintStyle: AppText.body.copyWith(color: AppColors.textSecondary),
    ),
    splashFactory: InkRipple.splashFactory,
  );
}
