import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF6200EA);
  static const Color primaryDark = Color(0xFF3700B3);
  static const Color secondary = Color(0xFF03DAC6);
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Colors.white;
  static const Color error = Color(0xFFB00020);
  static const Color textPrimary = Color(0xFF000000);
  static const Color textSecondary = Color(0xFF757575);

  // Semantic UI Colors
  static const Color success = Colors.green;
  static const Color successDark = Color(0xFF388E3C); // Colors.green[700]
  static const Color errorLight = Color(
    0xFFFFEBEE,
  ); // Colors.red.withValues(alpha: 0.1)
  static const Color successLight = Color(
    0xFFE8F5E9,
  ); // Colors.green.withValues(alpha: 0.1)

  // UI Element Colors
  static const Color borderLight = Color(0xFFEEEEEE); // Colors.grey[200]
  static const Color shimmerBase = Color(0xFFE0E0E0); // Colors.grey[300]
  static const Color shimmerHighlight = Color(0xFFF5F5F5); // Colors.grey[100]
  static const Color surfaceScaffold = Color(0xFFF5F5F5); // Colors.grey[100]
  static const Color shadowColor = Colors.black12;

  // Text Colors
  static const Color textDark = Colors.black87;
  static const Color textMuted = Color(0xFF9E9E9E); // Colors.grey[500]
  static const Color textSubtle = Color(0xFF616161); // Colors.grey[700]
}
