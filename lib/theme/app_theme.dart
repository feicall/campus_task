import 'package:material_ui/material_ui.dart';

class AppColors {
  static const background = Color(0xFFF6F4EE);
  static const surface = Color(0xFFFFFFFF);
  static const ink = Color(0xFF14201C);
  static const muted = Color(0xFF55655E);
  static const primary = Color(0xFF0F5C4D);
  static const onPrimary = Color(0xFFFFFFFF);
  static const onPrimaryMuted = Color(0xFFD5E6E1);
  static const accent = Color(0xFFF2A93B);
  static const outline = Color(0xFFE2DED3);
  static const doneBg = Color(0xFFE3F1EC);
  static const skeleton = Color(0xFFE9E5DA);
}

class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
}

class AppRadius {
  static const double card = 20;
  static const double chip = 999;
}

class AppText {
  static const eyebrow = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    letterSpacing: 1.2,
    color: AppColors.primary,
  );
  static const display = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w800,
    height: 1.15,
    letterSpacing: -0.5,
    color: AppColors.ink,
  );
  static const heading = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
  );
  static const title = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );
  static const body = TextStyle(fontSize: 14, color: AppColors.muted);
  static const label = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.3,
  );
}

ThemeData buildAppTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: AppColors.primary).copyWith(
    primary: AppColors.primary,
    onPrimary: AppColors.onPrimary,
    surface: AppColors.surface,
    onSurface: AppColors.ink,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.background,
  );
}
