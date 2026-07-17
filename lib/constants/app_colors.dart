// Central color palette for LifeHub. Emerald-based, calm and premium.
import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(0xFF10B981); // Emerald 500
  static const Color primaryDark = Color(0xFF059669);
  static const Color primaryLight = Color(0xFF6EE7B7);

  // Accents
  static const Color accentBlue = Color(0xFF3B82F6);
  static const Color accentAmber = Color(0xFFF59E0B);
  static const Color accentRose = Color(0xFFF43F5E);
  static const Color accentViolet = Color(0xFF8B5CF6);

  // Neutrals — light
  static const Color bgLight = Color(0xFFF7F8FA);
  static const Color surfaceLight = Colors.white;
  static const Color textLight = Color(0xFF0F172A);
  static const Color mutedLight = Color(0xFF64748B);
  static const Color borderLight = Color(0xFFE5E7EB);

  // Neutrals — dark
  static const Color bgDark = Color(0xFF0B1220);
  static const Color surfaceDark = Color(0xFF111827);
  static const Color textDark = Color(0xFFF8FAFC);
  static const Color mutedDark = Color(0xFF94A3B8);
  static const Color borderDark = Color(0xFF1F2937);

  // Semantic
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color danger = Color(0xFFEF4444);

  // Gradients
  static const LinearGradient emeraldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF10B981), Color(0xFF059669)],
  );

  static const LinearGradient softGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFECFDF5), Color(0xFFD1FAE5)],
  );
}
