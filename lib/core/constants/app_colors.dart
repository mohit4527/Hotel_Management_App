import 'package:flutter/material.dart';

/// StayAI Brand Color Palette
/// Primary: Deep Blue-Purple gradient matching the logo
class AppColors {
  AppColors._();

  // ─── Brand Colors ───────────────────────────────────────────────────────────
  static const Color primary = Color(0xFF3B5BDB);       // Royal Blue
  static const Color primaryDark = Color(0xFF2C46C7);
  static const Color primaryLight = Color(0xFF748FFC);
  static const Color secondary = Color(0xFF7C3AED);     // Purple
  static const Color secondaryDark = Color(0xFF6D28D9);
  static const Color secondaryLight = Color(0xFFA78BFA);
  static const Color accent = Color(0xFF06B6D4);        // Cyan accent

  // ─── Gradient Colors ────────────────────────────────────────────────────────
  static const Color gradientStart = Color(0xFF3B5BDB);
  static const Color gradientMid = Color(0xFF5C3DC7);
  static const Color gradientEnd = Color(0xFF7C3AED);

  // ─── Light Theme ────────────────────────────────────────────────────────────
  static const Color lightBackground = Color(0xFFF8F9FF);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightDivider = Color(0xFFE8EAFF);
  static const Color lightTextPrimary = Color(0xFF1A1D3A);
  static const Color lightTextSecondary = Color(0xFF6B7280);
  static const Color lightTextHint = Color(0xFFB0B7C3);
  static const Color lightBorder = Color(0xFFE5E7EB);
  static const Color lightInputFill = Color(0xFFF3F4FF);

  // ─── Dark Theme ─────────────────────────────────────────────────────────────
  static const Color darkBackground = Color(0xFF0D0F1A);
  static const Color darkSurface = Color(0xFF151728);
  static const Color darkCard = Color(0xFF1E2035);
  static const Color darkDivider = Color(0xFF2A2D45);
  static const Color darkTextPrimary = Color(0xFFF1F3FF);
  static const Color darkTextSecondary = Color(0xFF9CA3AF);
  static const Color darkTextHint = Color(0xFF6B7280);
  static const Color darkBorder = Color(0xFF2D3055);
  static const Color darkInputFill = Color(0xFF1A1D35);

  // ─── Status Colors ──────────────────────────────────────────────────────────
  static const Color success = Color(0xFF10B981);
  static const Color successLight = Color(0xFFD1FAE5);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFEF3C7);
  static const Color error = Color(0xFFEF4444);
  static const Color errorLight = Color(0xFFFEE2E2);
  static const Color info = Color(0xFF3B82F6);
  static const Color infoLight = Color(0xFFDBEAFE);

  // ─── Category Colors ────────────────────────────────────────────────────────
  static const Color hostelColor = Color(0xFF3B5BDB);
  static const Color pgColor = Color(0xFF7C3AED);
  static const Color flatColor = Color(0xFF059669);
  static const Color sharedRoomColor = Color(0xFFF59E0B);
  static const Color privateRoomColor = Color(0xFFEC4899);

  // ─── Chart Colors ───────────────────────────────────────────────────────────
  static const List<Color> chartColors = [
    Color(0xFF3B5BDB),
    Color(0xFF7C3AED),
    Color(0xFF06B6D4),
    Color(0xFF10B981),
    Color(0xFFF59E0B),
    Color(0xFFEF4444),
  ];

  // ─── Gradients ──────────────────────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gradientStart, gradientMid, gradientEnd],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF3B5BDB), Color(0xFF7C3AED)],
  );

  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF059669), Color(0xFF10B981)],
  );

  static const LinearGradient warningGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFD97706), Color(0xFFF59E0B)],
  );

  static const LinearGradient errorGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFDC2626), Color(0xFFEF4444)],
  );

  static const LinearGradient darkCardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1E2035), Color(0xFF252845)],
  );

  // ─── Overlay ────────────────────────────────────────────────────────────────
  static Color overlayLight = Colors.white.withOpacity(0.1);
  static Color overlayDark = Colors.black.withOpacity(0.3);
  static Color shimmerBase = const Color(0xFFE0E0E0);
  static Color shimmerHighlight = const Color(0xFFF5F5F5);
}
