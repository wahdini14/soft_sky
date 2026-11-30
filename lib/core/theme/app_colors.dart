import 'package:material_ui/material_ui.dart';

class AppColors {
  AppColors._();

  static const babyBlue = Color(0xFFB9D8F5);
  static const skyBlue = Color(0xFFDCEEFF);
  static const lavender = Color(0xFFDCD8F5);
  static const softPink = Color(0xFFF5E9F5);
  static const cloudWhite = Color(0xFFFFFCF5);
  static const textPrimary = Color(0xFF40566D);
  static const textSecondary = Color(0xFF8A9AAA);
  static const accent = Color(0xFF5B8FD4);

  /// Gradient untuk hero card dan kartu kota
  static const skyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [skyBlue, babyBlue, lavender],
  );

  /// Gradient latar halaman (biru, lavender, pink lembut)
  static const pageGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFEAF4FF), Color(0xFFE4E0F8), Color(0xFFF8E9F6)],
  );

  /// Gradient untuk kartu jam "sekarang"
  static const nowGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [babyBlue, lavender, softPink],
  );
}