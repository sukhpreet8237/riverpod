import 'package:flutter/material.dart';

// ── App-wide theme — single source of truth for every screen's colors.
// Registered as a ThemeExtension on MaterialApp (see main.dart) so any
// widget can reach it via `context.appTheme` instead of a static class. ────
class AppTheme extends ThemeExtension<AppTheme> {
  final bool isDark;
  const AppTheme(this.isDark);

  // Surfaces
  Color get bg => isDark ? const Color(0xFF0F0F0F) : AppThemeColors.background;
  Color get surface => isDark ? const Color(0xFF181818) : Colors.white;
  Color get surfaceElevated => isDark ? const Color(0xFF202020) : Colors.white;
  Color get surfaceAlt => isDark ? const Color(0xFF202020) : const Color(0xFFEDE8DF);
  Color get cardBg => isDark ? const Color(0xFF1C1C1C) : Colors.white;

  // Brand — deep navy, constant across brightness. Used as a *background*
  // fill (cards, gradients, buttons, badges) where white text sits on top,
  // so it stays the same rich navy in both modes rather than lightening.
  Color get primary => AppThemeColors.primary;
  Color get primaryLight => AppThemeColors.primaryLight;
  Color get accent => AppThemeColors.accent;
  Color get accentGold => AppThemeColors.gold;
  Color get accentGoldLight => AppThemeColors.goldLight;
  Color get sage => AppThemeColors.sage;

  // Brand-emphasis *foreground* color — for text/icons that sit directly on
  // an adaptive surface (bg/surface/cardBg) rather than on a fixed navy
  // fill. Deep navy reads fine there in light mode, but is too close to
  // dark mode's near-black surfaces to stay legible, so it swaps to the
  // gold accent instead of inventing a new, jarring blue.
  Color get primaryAccent => isDark ? AppThemeColors.gold : AppThemeColors.primary;

  // Text
  Color get textMain => isDark ? const Color(0xFFF0F0F0) : AppThemeColors.textPrimary;
  Color get textSecondary => isDark ? const Color(0xFF8A8A8A) : AppThemeColors.textSecondary;
  Color get textMuted => isDark ? const Color(0xFF555555) : const Color(0xFFAAAAAA);

  // Borders & dividers
  Color get border => isDark ? const Color(0xFF2A2A2A) : AppThemeColors.border;
  Color get divider => isDark ? const Color(0xFF242424) : const Color(0xFFF2EFE9);
  Color get shadow => isDark ? Colors.black.withOpacity(.5) : AppThemeColors.primary.withOpacity(.06);
  Color get shadowMd => isDark ? Colors.black.withOpacity(.65) : AppThemeColors.primary.withOpacity(.10);

  // Brand gradients — constant across brightness (fixed-color surfaces,
  // e.g. hero banners/buttons), just centralised here as a single source.
  LinearGradient get navyGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [primary, primaryLight],
      );
  LinearGradient get goldGradient =>
      LinearGradient(colors: [accentGold, accentGoldLight]);
  LinearGradient get heroOverlay => LinearGradient(
        colors: [
          primary.withOpacity(.94),
          primary.withOpacity(.53),
          primary.withOpacity(.10),
        ],
        begin: Alignment.bottomCenter,
        end: Alignment.topCenter,
        stops: const [0.0, 0.5, 1.0],
      );

  @override
  AppTheme copyWith({bool? isDark}) => AppTheme(isDark ?? this.isDark);

  @override
  AppTheme lerp(ThemeExtension<AppTheme>? other, double t) {
    if (other is! AppTheme) return this;
    return t < 0.5 ? this : other;
  }
}

/// Reach the app's active [AppTheme] from anywhere: `context.appTheme`.
extension AppThemeX on BuildContext {
  AppTheme get appTheme => Theme.of(this).extension<AppTheme>()!;
}

class AppThemeColors {
  static const primary = Color(0xFF1A2B3C);
  static const primaryLight = Color(0xFF2C4A62);

  static const accent = Color(0xFFCF6742);

  static const gold = Color(0xFFBFA06A);
  static const goldLight = Color(0xFFD4B882);

  static const sage = Color(0xFF4A7C65);

  static const background = Color(0xFFF9F8F6);

  static const card = Colors.white;

  static const textPrimary = Color(0xFF1A1A1A);

  static const textSecondary = Color(0xFF666666);

  static const border = Color(0xFFEBE8E3);

  static const navyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryLight],
  );

  static const goldGradient = LinearGradient(
    colors: [gold, goldLight],
  );
}
