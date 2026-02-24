import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// ================= COLORS =================
class AppColors {

  /// BRAND
  static const Color primary = Color(0xFFFF0303);
  static const Color primaryDark = Color(0xFF990202);

  /// BACKGROUND
  static const Color background = Colors.white;

  /// TEXT
  static const Color textPrimary = Color(0xFF2B0B0B);
  static const Color  textSecondary = Color(0xFF9B9B9B);

  /// BORDERS
  static const Color border = Color(0xFFE5E5E5);

  /// NEW → SURFACE COLORS (IMPORTANT FOR DASHBOARD)

  /// soft pink cards like wallet / stats
  static const Color surfaceSoft = Color(0xFFF6E3E3);

  /// general light card
  static const Color surface = Color(0xFFF9F9F9);

  /// white card
  static const Color card = Colors.white;

  /// success badge green
  static const Color success = Color(0xFF2ECC71);

  /// BRAND GRADIENT
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryDark],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  /// DASHBOARD HERO RED GRADIENT
  static const LinearGradient heroGradient = LinearGradient(
    colors: [
      Color(0xFFFF1A1A),
      Color(0xFFB80000),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
/// ================= TEXT STYLES =================
class AppTextStyles {

  /// INTER → PRIMARY FONT
  static final TextStyle heading = GoogleFonts.inter(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );
  static final TextStyle subheading = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  static final TextStyle body = GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static final TextStyle subBody = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static final TextStyle button = GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  /// POPPINS → SECONDARY FONT
  static final TextStyle label = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static final TextStyle subLabel = GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );


  static final TextStyle small = GoogleFonts.poppins(
    fontSize: 12,
    color: AppColors.textSecondary,
  );
}

/// ================= THEME =================
class AppTheme {

  static ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    scaffoldBackgroundColor: AppColors.background,

    /// DEFAULT FONT = INTER
    textTheme: GoogleFonts.interTextTheme().apply(
      bodyColor: AppColors.textPrimary,
      displayColor: AppColors.textPrimary,
    ),

    /// COLOR SCHEME (Material3 safe)
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.primaryDark,
      onSecondary: Colors.white,
      error: Colors.red,
      onError: Colors.white,
      surface: AppColors.background,
      onSurface: AppColors.textPrimary,
    ),

    /// APPBAR
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      iconTheme: IconThemeData(color: AppColors.textPrimary),
    ),

    /// ELEVATED BUTTON DEFAULT
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: const Size.fromHeight(56),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        textStyle: GoogleFonts.inter(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    /// INPUT FIELDS
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      hintStyle: GoogleFonts.inter(color: AppColors.textSecondary),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 1.5,
        ),
      ),
    ),
  );
}

/// ================= OPTIONAL GLASS =================
class GlassMorphism {
  static BoxDecoration decoration({
    double blurOpacity = 0.12,
    double borderOpacity = 0.25,
    double radius = 20,
  }) {
    return BoxDecoration(
      color: Colors.white.withValues(alpha: blurOpacity),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: Colors.white.withValues(alpha: borderOpacity),
        width: 1.2,
      ),
    );
  }
}