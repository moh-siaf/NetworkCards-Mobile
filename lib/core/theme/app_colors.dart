import 'package:flutter/material.dart';

abstract final class AppColors {
  // Brand
  static const primary = Color(0xFF9E3B42);
  static const primaryDark = Color(0xFF6E2429);
  static const secondary = Color(0xFFE7E9EF);
  static const brandAccent = Color(0xFFD66D6B);
  static const cardHighlight = Color(0xFF151925);

  // Status
  static const orderPending = Color(0xFFE2B13C);
  static const success = Color(0xFF4CB892);
  static const warning = Color(0xFFE2B13C);
  static const danger = Color(0xFFD65A6C);

  // Light Mode
  static const lightBackground = Color(0xFFF5F6F8);
  static const lightSurface = Color(0xFFECEEF2);
  static const lightBorder = Color(0xFFDADEE6);

  // Dark Mode
  static const darkBackground = Color(0xFF0D1019);
  static const darkSurface = Color(0xFF151925);

  // Text Colors
  static const white = Color(0xFFE5E7EE);
  static const softWhite = Color(0xFFF3F4F8);

  static const textPrimaryLight = Color(0xFF161820);
  static const textPrimaryDark = Color(0xFFE5E7EE);

  static const textSecondaryLight = Color(0xFF5A6070);
  static const textSecondaryDark = Color(0xFF989FB3);

  static const textHintLight = Color(0xFF888F9E);
  static const textHintDark = Color(0xFF686F82);

  // Icon Colors: Subtle / Muted
  static const iconLight = Color(0xFF888F9E);
  static const iconDark = Color(0xFF686F82);

  // Input Fields
  static const fieldBackgroundLight = Color(0xFFE3E6EC);
  static const fieldBackgroundDark = Color(0xFF1B2030);

  // Dividers
  static const dividerLight = Color(0xFFDADEE6);
  static const dividerDark = Color(0xFF23293B);

  // Navigation Indicators
  static const lightNavIndicator = Color(0x249E3B42);
  static const darkNavIndicator = Color(0x24D66D6B);
}