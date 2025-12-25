import 'package:flutter/material.dart';

abstract class AppColors {
  // Primary
  static const Color primary = Color(0xFF2196F3);
  static const Color primaryDark = Color(0xFF1976D2);
  static const Color primaryLight = Color(0xFFBBDEFB);

  // Dark theme backgrounds
  static const Color backgroundDark = Color(0xFF0D1B2A);
  static const Color surfaceDark = Color(0xFF1B2838);
  static const Color inputBackground = Color(0xFF152232);
  static const Color cardBackground = Color(0xFF1B2838);

  // Status colors for connection/online state
  static const Color online = Color(0xFF4CAF50);
  static const Color offline = Color(0xFF9E9E9E);
  static const Color unknown = Color(0xFF757575);

  // General status
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFF44336);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0BEC5);
  static const Color textHint = Color(0xFF78909C);

  // Location
  static const Color locationMarker = Color(0xFF4CAF50);
  static const Color trackingPath = Color(0xFF2196F3);

  // Dividers and borders
  static const Color divider = Color(0xFF37474F);
  static const Color border = Color(0xFF455A64);
}
