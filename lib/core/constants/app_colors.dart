import 'package:flutter/material.dart';

/// ZeroTrust Cyberpunk Color Palette
/// JARVIS/Iron Man inspired with neon cyan and electric blue
class AppColors {
  AppColors._();

  // Primary Neon Colors
  static const Color neonCyan = Color(0xFF00F5FF);
  static const Color neonCyanDark = Color(0xFF00C4CC);
  static const Color electricBlue = Color(0xFF0066FF);
  static const Color matrixGreen = Color(0xFF00FF41);

  // Primary (legacy compatibility)
  static const Color primary = neonCyan;
  static const Color primaryLight = Color(0xFF66FFFF);
  static const Color primaryDark = neonCyanDark;

  // Background Colors - Deep Black/Dark Blue
  static const Color background = Color(0xFF000A14);
  static const Color surface = Color(0xFF0D1B2A);
  static const Color surfaceLight = Color(0xFF1B2838);
  static const Color card = Color(0xFF0D1B2A);

  // Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF8AB4F8);
  static const Color textMuted = Color(0xFF5C7899);
  static const Color textCyan = neonCyan;

  // Status Colors - Neon Style
  static const Color safe = Color(0xFF00FF41); // Matrix green
  static const Color caution = Color(0xFFFFD600); // Neon yellow
  static const Color critical = Color(0xFFFF0040); // Neon red/pink

  // Accent Colors
  static const Color accent = electricBlue;
  static const Color accentLight = Color(0xFF4D94FF);

  // Glow/Effect Colors
  static const Color glow = Color(0xFF00F5FF);
  static const Color glowSecondary = Color(0xFF0066FF);
  static const Color scannerLine = Color(0xFF00F5FF);

  // Border Colors
  static const Color border = Color(0xFF1B3A5C);
  static const Color borderLight = Color(0xFF2D4A6C);
  static const Color borderGlow = neonCyan;

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [neonCyan, electricBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [background, surface],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient hudGradient = LinearGradient(
    colors: [Color(0x0000F5FF), Color(0x8000F5FF), Color(0x0000F5FF)],
    stops: [0.0, 0.5, 1.0],
  );

  static const RadialGradient radarGradient = RadialGradient(
    colors: [Color(0x4000F5FF), Color(0x0000F5FF)],
    center: Alignment.center,
    radius: 0.8,
  );
}
