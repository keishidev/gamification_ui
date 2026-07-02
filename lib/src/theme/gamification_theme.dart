import 'package:flutter/material.dart';

/// Shared palette for all gamification widgets.
///
/// Every widget resolves its colors through [GamificationTheme.of], which
/// falls back to sensible defaults derived from the ambient [ColorScheme].
/// To customize globally, register the extension on your [ThemeData]:
///
/// ```dart
/// MaterialApp(
///   theme: ThemeData(
///     extensions: const [
///       GamificationTheme(flameColor: Colors.red),
///     ],
///   ),
/// )
/// ```
@immutable
class GamificationTheme extends ThemeExtension<GamificationTheme> {
  /// Creates a gamification palette. Unset colors fall back to defaults at
  /// resolution time.
  const GamificationTheme({
    this.flameColor,
    this.coinColor,
    this.xpColor,
    this.lockedColor,
    this.positiveColor,
    this.negativeColor,
    this.gold,
    this.silver,
    this.bronze,
  });

  /// Streak flames. Defaults to a hot orange.
  final Color? flameColor;

  /// Coins and point balances. Defaults to an amber gold.
  final Color? coinColor;

  /// XP bars and progress fills. Defaults to [ColorScheme.primary].
  final Color? xpColor;

  /// Locked/disabled elements. Defaults to `onSurface` at 38% opacity.
  final Color? lockedColor;

  /// Positive amounts and upward rank changes.
  final Color? positiveColor;

  /// Negative amounts and downward rank changes.
  final Color? negativeColor;

  /// First place / gold tier.
  final Color? gold;

  /// Second place / silver tier.
  final Color? silver;

  /// Third place / bronze tier.
  final Color? bronze;

  /// Resolves the palette for [context], merging any registered
  /// [GamificationTheme] extension over the built-in defaults.
  static GamificationThemeData of(BuildContext context) {
    final theme = Theme.of(context);
    final ext = theme.extension<GamificationTheme>();
    final scheme = theme.colorScheme;
    return GamificationThemeData(
      flameColor: ext?.flameColor ?? const Color(0xFFFF6D00),
      coinColor: ext?.coinColor ?? const Color(0xFFFFB300),
      xpColor: ext?.xpColor ?? scheme.primary,
      lockedColor:
          ext?.lockedColor ?? scheme.onSurface.withValues(alpha: 0.38),
      positiveColor: ext?.positiveColor ?? const Color(0xFF2E7D32),
      negativeColor: ext?.negativeColor ?? const Color(0xFFC62828),
      gold: ext?.gold ?? const Color(0xFFFFB300),
      silver: ext?.silver ?? const Color(0xFF90A4AE),
      bronze: ext?.bronze ?? const Color(0xFFA1887F),
    );
  }

  @override
  GamificationTheme copyWith({
    Color? flameColor,
    Color? coinColor,
    Color? xpColor,
    Color? lockedColor,
    Color? positiveColor,
    Color? negativeColor,
    Color? gold,
    Color? silver,
    Color? bronze,
  }) {
    return GamificationTheme(
      flameColor: flameColor ?? this.flameColor,
      coinColor: coinColor ?? this.coinColor,
      xpColor: xpColor ?? this.xpColor,
      lockedColor: lockedColor ?? this.lockedColor,
      positiveColor: positiveColor ?? this.positiveColor,
      negativeColor: negativeColor ?? this.negativeColor,
      gold: gold ?? this.gold,
      silver: silver ?? this.silver,
      bronze: bronze ?? this.bronze,
    );
  }

  @override
  GamificationTheme lerp(GamificationTheme? other, double t) {
    if (other == null) return this;
    return GamificationTheme(
      flameColor: Color.lerp(flameColor, other.flameColor, t),
      coinColor: Color.lerp(coinColor, other.coinColor, t),
      xpColor: Color.lerp(xpColor, other.xpColor, t),
      lockedColor: Color.lerp(lockedColor, other.lockedColor, t),
      positiveColor: Color.lerp(positiveColor, other.positiveColor, t),
      negativeColor: Color.lerp(negativeColor, other.negativeColor, t),
      gold: Color.lerp(gold, other.gold, t),
      silver: Color.lerp(silver, other.silver, t),
      bronze: Color.lerp(bronze, other.bronze, t),
    );
  }
}

/// A fully resolved [GamificationTheme] — every color is non-null.
///
/// Obtained via [GamificationTheme.of].
@immutable
class GamificationThemeData {
  /// Creates a resolved palette.
  const GamificationThemeData({
    required this.flameColor,
    required this.coinColor,
    required this.xpColor,
    required this.lockedColor,
    required this.positiveColor,
    required this.negativeColor,
    required this.gold,
    required this.silver,
    required this.bronze,
  });

  /// Streak flames.
  final Color flameColor;

  /// Coins and point balances.
  final Color coinColor;

  /// XP bars and progress fills.
  final Color xpColor;

  /// Locked/disabled elements.
  final Color lockedColor;

  /// Positive amounts and upward rank changes.
  final Color positiveColor;

  /// Negative amounts and downward rank changes.
  final Color negativeColor;

  /// First place / gold tier.
  final Color gold;

  /// Second place / silver tier.
  final Color silver;

  /// Third place / bronze tier.
  final Color bronze;

  /// Medal color for a 1-based [rank], or `null` for ranks below third.
  Color? medalColor(int rank) {
    switch (rank) {
      case 1:
        return gold;
      case 2:
        return silver;
      case 3:
        return bronze;
    }
    return null;
  }
}
