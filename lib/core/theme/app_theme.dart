import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  /// Satu nilai radius untuk semua card, supaya konsisten
  static const double radius = 22;
  static const double pagePadding = 20;

  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: Colors.transparent,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.accent,
        surface: AppColors.cloudWhite,
      ),
    );

    final text = GoogleFonts.plusJakartaSansTextTheme(base.textTheme).apply(
      bodyColor: AppColors.textPrimary,
      displayColor: AppColors.textPrimary,
    );

    return base.copyWith(textTheme: text);
  }

  // Style khusus yang dipakai berulang
  static TextStyle get bigTemp => GoogleFonts.plusJakartaSans(
        fontSize: 84,
        fontWeight: FontWeight.w800,
        height: 1,
        letterSpacing: -3,
        color: Colors.white,
      );

  static TextStyle get title => GoogleFonts.plusJakartaSans(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      );

  static TextStyle get subtitle => GoogleFonts.plusJakartaSans(
        fontSize: 13,
        color: AppColors.textSecondary,
      );
}