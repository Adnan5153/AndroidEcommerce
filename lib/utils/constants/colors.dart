import 'package:flutter/material.dart';

class TColors {
  TColors._();

  // App basic colors
  static const Color primaryColor = Color(0xFF1E3A8A);
  static const Color primaryVariant = Color(0xFF162F6C);
  static const Color secondaryColor = Color(0xFF0F766E);
  static const Color accentColor = Color(0xFF22C55E);
  static const Color surfaceColor = Color(0xFFFFFFFF);
  static const Color scaffoldBackgroundColor = Color(0xFFF8FAFC);
  static const Color cardBackgroundColor = Color(0xFFF1F5F9);
  static const Color black = Color(0xFF000000);
  static const Color darkGrey = Color(0xFF4B5563);
  static const Color grey = Color(0xFF808080);


  // Gradient colors
  static const Gradient linearGradient = LinearGradient(
    colors: [Color(0xFF1E3A8A), Color(0xFF0F766E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Text colors
  static const Color textPrimary = Color(0xFF111827);
  static const Color textSecondary = Color(0xFF4B5563);
  static const Color textHint = Color(0xFF6B7280);
  static const Color textDisabled = Color(0xFF9CA3AF);
  static const Color textInverse = Color(0xFFFFFFFF);

  // Background colors
  static const Color backgroundPrimary = Color(0xFFF8FAFC);
  static const Color backgroundSecondary = Color(0xFFF1F5F9);
  static const Color backgroundMuted = Color(0xFFE2E8F0);
  static const Color backgroundElevated = Color(0xFFFFFFFF);
  static const Color backgroundOverlay = Color(0x1A111827);

  // Background container colors
  static const Color containerPrimary = Color(0xFFFFFFFF);
  static const Color containerSecondary = Color(0xFFF8FAFC);
  static const Color containerAccent = Color(0xFFE0F2FE);
  static const Color containerBorder = Color(0xFFD1D5DB);

  // Button colors
  static const Color buttonPrimary = Color(0xFF1E3A8A);
  static const Color buttonPrimaryHover = Color(0xFF162F6C);
  static const Color buttonSecondary = Color(0xFF0F766E);
  static const Color buttonDisabled = Color(0xFF94A3B8);
  static const Color buttonText = Color(0xFFFFFFFF);

  // Error and validation colors
  static const Color errorColor = Color(0xFFDC2626);
  static const Color errorBackground = Color(0xFFFEE2E2);
  static const Color warningColor = Color(0xFFF59E0B);
  static const Color successColor = Color(0xFF16A34A);
  static const Color infoColor = Color(0xFF2563EB);

  // Neutral shades
  static const Color neutral900 = Color(0xFF111827);
  static const Color neutral800 = Color(0xFF1F2937);
  static const Color neutral700 = Color(0xFF374151);
  static const Color neutral600 = Color(0xFF4B5563);
  static const Color neutral500 = Color(0xFF6B7280);
  static const Color neutral400 = Color(0xFF9CA3AF);
  static const Color neutral300 = Color(0xFFD1D5DB);
  static const Color neutral200 = Color(0xFFE5E7EB);
  static const Color neutral100 = Color(0xFFF3F4F6);
}
