import 'package:flutter/material.dart';

enum AppColorTheme {
  skyAzureIce,
  cobaltMist,
  frostedDaylight,
}

class AppColors {
  static AppColorTheme currentTheme = AppColorTheme.skyAzureIce;

  static void switchTheme(AppColorTheme theme) {
    currentTheme = theme;
  }

  // Primary: Vibrant Sky Cobalt (matching reference image)
  static const Color primary = Color(0xFF3B82F6);
  static const Color primaryDark = Color(0xFF2563EB);
  static const Color primaryLight = Color(0xFFEAF3FF);

  // Secondary Accent: Soft Azure & Ice Blue
  static const Color brandGold = Color(0xFF4B93EC);
  static const Color brandGoldBorder = Color(0x554B93EC);
  static const Color gold = Color(0xFF4B93EC);
  static const Color goldBright = Color(0xFF93C5FD);
  static const Color goldLight = Color(0xFFEFF6FF);
  static const Color goldBorder = Color(0xFFBFDBFE);
  static const Color goldDark = Color(0xFF1D4ED8);

  // Action & Header tokens (Sky Azure Gradient)
  static const Color actionGreen = Color(0xFF3B82F6);
  static const Color actionGreenDark = Color(0xFF2563EB);

  static const Color headerGreen = Color(0xFF3B82F6);
  static const Color headerGreenDark = Color(0xFF60A5FA);

  static const Color cardBlue = Color(0xFFEFF6FF);
  static const Color iconBlue = Color(0xFF3B82F6);
  static const Color iconBlueLight = Color(0xFFDBEAFE);

  static const Color accent = Color(0xFF60A5FA);
  static const Color cards = Color(0xFFFFFFFF);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF5BA4F5), Color(0xFF2563EB)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient headerGradient = LinearGradient(
    colors: [
      Color(0xFF3B82F6),
      Color(0xFF5CA6F7),
      Color(0xFF8EC5FC),
    ],
    stops: [0, 0.55, 1],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFF60A5FA), Color(0xFF2563EB)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient actionGreenGradient = LinearGradient(
    colors: [Color(0xFF3B82F6), Color(0xFF2563EB)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Sky Mist & Frosted Ice-White Surfaces (matching reference image)
  static const Color scaffoldBackground = Color(0xFFEBF3FC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBg = Color(0xFFFFFFFF);
  static const Color surfaceElevated = Color(0xFFF3F8FE);
  static const Color surfaceSecondary = Color(0xFFE3EEF9);
  static const Color bottomNavBg = Color(0xFFFFFFFF);

  // Crisp Slate Typography
  static const Color textHeading = Color(0xFF111827);
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF5B6B7F);
  static const Color textMuted = Color(0xFF8A99AD);
  static const Color textWhite = Color(0xFFFFFFFF);

  // Soft Ice Borders & Inputs
  static const Color border = Color(0xFFD6E4F5);
  static const Color borderLight = Color(0xFFE8F1FC);
  static const Color borderFocused = Color(0xFF3B82F6);
  static const Color divider = Color(0xFFE2ECF8);
  static const Color inputBg = Color(0xFFF4F8FD);
  static const Color inputBorder = Color(0xFFDCE8F6);

  // Semantic Status (matching reference check & error colors)
  static const Color success = Color(0xFF22C55E);
  static const Color successBg = Color(0xFFECFDF3);
  static const Color successBorder = Color(0xFFBBF7D0);

  static const Color error = Color(0xFFEF4444);
  static const Color errorBg = Color(0xFFFEF2F2);
  static const Color errorBorder = Color(0xFFFECACA);

  static const Color warning = Color(0xFFF59E0B);
  static const Color warningBg = Color(0xFFFFFBEB);
  static const Color warningBorder = Color(0xFFFDE68A);

  static const Color info = Color(0xFF3B82F6);
  static const Color infoBg = Color(0xFFEFF6FF);
  static const Color infoBorder = Color(0xFFBFDBFE);

  static const Color reviewAmberBg = Color(0xFFFFFBEB);
  static const Color reviewAmberCircle = Color(0xFFFEF3C7);
  static const Color reviewAmberBorder = Color(0xFFFDE68A);
  static const Color reviewAmberText = Color(0xFF92400E);
  static const Color reviewAmberDark = Color(0xFFD97706);

  static const Color readOnlyTag = Color(0xFFD97706);

  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: const Color(0xFF3B82F6).withValues(alpha: 0.08),
          blurRadius: 20,
          offset: const Offset(0, 6),
        ),
        BoxShadow(
          color: const Color(0xFF111827).withValues(alpha: 0.03),
          blurRadius: 6,
          offset: const Offset(0, 2),
        ),
      ];

  static List<BoxShadow> get elevatedShadow => [
        BoxShadow(
          color: const Color(0xFF2563EB).withValues(alpha: 0.16),
          blurRadius: 24,
          offset: const Offset(0, 10),
        ),
      ];

  static List<BoxShadow> get glowPrimary => [
        BoxShadow(
          color: primary.withValues(alpha: 0.28),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ];

  static List<BoxShadow> get amberShadow => [
        BoxShadow(
          color: warning.withValues(alpha: 0.18),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ];

  static List<BoxShadow> get errorShadow => [
        BoxShadow(
          color: error.withValues(alpha: 0.16),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ];
}
