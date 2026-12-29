import 'package:material_ui/material_ui.dart';

class AppColors {
  AppColors._();

  // Signature White & Blue brand palette
  static const Color primary = Color(0xFF155EEF); // Royal Blue
  static const Color primaryDark = Color(0xFF0F3D9E); // Deep Legal Blue
  static const Color primarySoft = Color(0xFFEAF2FF); // Ice Blue tint
  static const Color accent = Color(0xFF0EA5E9); // Crisp Sky Blue
  static const Color navy = Color(0xFF0F254A); // Authoritative Navy

  // Semantic feedback colors (harmonized with white & blue)
  static const Color success = Color(0xFF15803D);
  static const Color warning = Color(0xFFB45309);
  static const Color danger = Color(0xFFDC2626);
  static const Color info = Color(0xFF0284C7);

  // Light theme surfaces (pure white + cool blue-tinted canvas)
  static const Color lightBackground = Color(0xFFF5F8FF);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceAlt = Color(0xFFF0F5FF);
  static const Color lightBorder = Color(0xFFDCE7F9);
  static const Color lightTextPrimary = Color(0xFF0F1F3D);
  static const Color lightTextSecondary = Color(0xFF4B5E7E);

  // Dark theme surfaces (deep midnight blue)
  static const Color darkBackground = Color(0xFF0A1426);
  static const Color darkSurface = Color(0xFF11203B);
  static const Color darkSurfaceAlt = Color(0xFF192C4E);
  static const Color darkBorder = Color(0xFF233B66);
  static const Color darkPrimary = Color(0xFF60A5FA);
}
