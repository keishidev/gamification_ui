import 'package:flutter/material.dart';

import '../theme/gamification_theme.dart';
import 'animated_points_counter.dart';

/// A pill chip showing a coin icon and the current balance.
///
/// The balance animates when it changes. Typically placed in an app bar.
class PointsBalanceChip extends StatelessWidget {
  /// Creates a balance chip.
  const PointsBalanceChip({
    super.key,
    required this.points,
    this.icon = Icons.paid,
    this.onTap,
    this.backgroundColor,
    this.foregroundColor,
    this.formatter,
  });

  /// Current balance.
  final int points;

  /// Leading coin icon.
  final IconData icon;

  /// Called when the chip is tapped (e.g. open the wallet screen).
  final VoidCallback? onTap;

  /// Chip background. Defaults to the coin color at low opacity.
  final Color? backgroundColor;

  /// Icon and text color. Defaults to the theme's coin color.
  final Color? foregroundColor;

  /// Formats the balance. Defaults to thousands separators.
  final String Function(int value)? formatter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gTheme = GamificationTheme.of(context);
    final fg = foregroundColor ?? gTheme.coinColor;
    final bg = backgroundColor ?? gTheme.coinColor.withValues(alpha: 0.15);

    return Material(
      color: bg,
      shape: const StadiumBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: fg),
              const SizedBox(width: 6),
              AnimatedPointsCounter(
                value: points,
                formatter: formatter,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: Color.lerp(fg, Colors.black, 0.25),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
