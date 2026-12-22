import 'package:flutter/material.dart';

enum AppColorTheme {
  finwiseMint,
  royalBlue,
  obsidianDark, // Deep Obsidian & Neon Mint
}

class AppColors {
  static AppColorTheme currentTheme = AppColorTheme.finwiseMint;

  static void switchTheme(AppColorTheme theme) {
    currentTheme = theme;
  }

  static const Color primary = Color(0xFF0A5C4E);
  static const Color primaryDark = Color(0xFF063D34);
  static const Color primaryLight = Color(0xFFE6F4F1);

  // Obsidian Emerald & Jade Teal accents (distinct modern fintech palette)
  static const Color brandGold = Color(0xFF0F9D7A);
  static const Color brandGoldBorder = Color(0x700F9D7A);
  static const Color gold = Color(0xFF0F9D7A);
  static const Color goldBright = Color(0xFF34D399);
  static const Color goldLight = Color(0xFFECFDF5);
  static const Color goldBorder = Color(0xFFA7F3D0);
  static const Color goldDark = Color(0xFF047857);

  static const Color actionGreen = Color(0xFF0D9488);
  static const Color actionGreenDark = Color(0xFF0F766E);

  static const Color headerGreen = Color(0xFF051D1A);
  static const Color headerGreenDark = Color(0xFF08352E);

  static const Color cardBlue = Color(0xFFE6F4F1);
  static const Color iconBlue = Color(0xFF0A5C4E);
  static const Color iconBlueLight = Color(0xFFCCEAE3);

  static const Color accent = Color(0xFF10B981);
  static const Color cards = Colors.white;

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF0F8A75), Color(0xFF0A5C4E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient headerGradient = LinearGradient(
    colors: [
      Color(0xFF051D1A),
      Color(0xFF08352E),
      Color(0xFF0E5E50),
    ],
    stops: [0, 0.55, 1],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFF34D399), Color(0xFF0F9D7A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient actionGreenGradient = LinearGradient(
    colors: [Color(0xFF10B981), Color(0xFF059669)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Color scaffoldBackground = Color(0xFFF3F8F7);
  static const Color surface = Colors.white;
  static const Color cardBg = Colors.white;
  static const Color surfaceElevated = Colors.white;
  static const Color surfaceSecondary = Color(0xFFE8F1EF);
  static const Color bottomNavBg = Colors.white;

  static const Color textHeading = Color(0xFF072924);
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF5B6E6A);
  static const Color textMuted = Color(0xFF8FA39E);
  static const Color textWhite = Colors.white;

  static const Color border = Color(0xFFD7E5E2);
  static const Color borderLight = Color(0xFFEBF3F1);
  static const Color borderFocused = Color(0xFF0F9D7A);
  static const Color divider = Color(0xFFE2E8F0);
  static const Color inputBg = Color(0xFFF8FAFC);
  static const Color inputBorder = Color(0xFFE2E8F0);

  static const Color success = Color(0xFF16803C);
  static const Color successBg = Color(0xFFEDF9F0);
  static const Color successBorder = Color(0xFFBCE5C8);

  static const Color error = Color(0xFFC53030);
  static const Color errorBg = Color(0xFFFEF2F2);
  static const Color errorBorder = Color(0xFFF9CACA);

  static const Color warning = Color(0xFFB7791F);
  static const Color warningBg = Color(0xFFFFFBEB);
  static const Color warningBorder = Color(0xFFF6E0B5);

  static const Color info = Color(0xFF6554D9);
  static const Color infoBg = Color(0xFFEEEBFF);
  static const Color infoBorder = Color(0xFFD4CBF8);

  static const Color reviewAmberBg = Color(0xFFFFF1DE);
  static const Color reviewAmberCircle = Color(0xFFF9E5C6);
  static const Color reviewAmberBorder = Color(0xFFE9D0A8);
  static const Color reviewAmberText = Color(0xFF975A12);
  static const Color reviewAmberDark = Color(0xFF71410C);

  static const Color readOnlyTag = Color(0xFF975A12);

  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: const Color(0xFF192542).withValues(alpha: 0.035),
          blurRadius: 18,
          offset: const Offset(0, 6),
        ),
        BoxShadow(
          color: const Color(0xFF091A2E).withValues(alpha: 0.01),
          blurRadius: 4,
          offset: const Offset(0, 1),
        ),
      ];

  static List<BoxShadow> get elevatedShadow => [
        BoxShadow(
          color: primary.withValues(alpha: 0.16),
          blurRadius: 24,
          offset: const Offset(0, 10),
        ),
      ];

  static List<BoxShadow> get glowPrimary => [
        BoxShadow(
          color: primary.withValues(alpha: 0.35),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ];

  static List<BoxShadow> get amberShadow => [
        BoxShadow(
          color: warning.withValues(alpha: 0.16),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ];

  static List<BoxShadow> get errorShadow => [
        BoxShadow(
          color: error.withValues(alpha: 0.14),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ];
}
